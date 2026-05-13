// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title ArcPay
 * @author ArcPay Team
 * @notice A simple, gas-efficient payment contract for stablecoin transfers on Arc Network
 * @dev Designed for UPI-style peer-to-peer payments with merchant support
 */

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/security/ReentrancyGuard.sol";

interface IUSDC is IERC20 {
    // USDC is standard ERC20, this interface is for type hints
}

contract ArcPay is Ownable, ReentrancyGuard {
    using SafeERC20 for IERC20;

    // ============ STATE VARIABLES ============

    /// @notice Address of the USDC token on Arc Testnet
    IERC20 public usdc;

    /// @notice Maximum note length to prevent abuse (256 characters)
    uint256 public constant MAX_NOTE_LENGTH = 256;

    /// @notice Fee percentage in basis points (100 = 0.01%, 1000 = 0.1%)
    uint256 public feePercentage = 0; // Initially 0 for testnet

    /// @notice Address where fees are collected
    address public feeRecipient;

    /// @notice Total value transferred through the contract
    uint256 public totalTransferredAmount;

    /// @notice Total number of transactions
    uint256 public totalTransactions;

    // ============ DATA STRUCTURES ============

    /// @notice Transaction record structure
    struct Transaction {
        address from;
        address to;
        uint256 amount;
        string note;
        uint256 timestamp;
        uint256 fee;
        bool isReceived; // true if this is a received payment
    }

    /// @notice User's transaction history (address => array of transactions)
    mapping(address => Transaction[]) public userTransactions;

    /// @notice User's balance tracking
    mapping(address => uint256) public userBalance;

    // ============ EVENTS ============

    /// @notice Emitted when a payment is sent
    event PaymentSent(
        indexed address from,
        indexed address to,
        uint256 amount,
        uint256 fee,
        string note,
        uint256 timestamp
    );

    /// @notice Emitted when a payment is received
    event PaymentReceived(
        indexed address from,
        indexed address to,
        uint256 amount,
        uint256 fee,
        string note,
        uint256 timestamp
    );

    /// @notice Emitted when fee is collected
    event FeeCollected(
        indexed address from,
        uint256 amount,
        uint256 timestamp
    );

    /// @notice Emitted when fee percentage is updated
    event FeePercentageUpdated(uint256 oldPercentage, uint256 newPercentage);

    /// @notice Emitted when fee recipient is updated
    event FeeRecipientUpdated(address oldRecipient, address newRecipient);

    // ============ ERRORS ============

    error InvalidAmount();
    error InvalidRecipient();
    error InsufficientBalance();
    error NotEnoughApproval();
    error TransactionFailed();
    error InvalidNoteLength();
    error OnlyOwner();

    // ============ MODIFIERS ============

    /// @notice Ensures amount is greater than 0
    modifier validAmount(uint256 amount) {
        if (amount == 0) revert InvalidAmount();
        _;
    }

    /// @notice Ensures recipient is valid address
    modifier validRecipient(address recipient) {
        if (recipient == address(0) || recipient == msg.sender)
            revert InvalidRecipient();
        _;
    }

    /// @notice Ensures note length is within limits
    modifier validNote(string memory note) {
        if (bytes(note).length > MAX_NOTE_LENGTH) revert InvalidNoteLength();
        _;
    }

    // ============ CONSTRUCTOR ============

    /**
     * @notice Initialize ArcPay contract
     * @param usdcAddress Address of USDC token on Arc Testnet
     * @dev USDC on Arc Testnet: Check official docs for the address
     */
    constructor(address usdcAddress) {
        require(usdcAddress != address(0), "Invalid USDC address");
        usdc = IERC20(usdcAddress);
        feeRecipient = msg.sender;
    }

    // ============ PAYMENT FUNCTIONS ============

    /**
     * @notice Send stablecoins to a recipient with optional note
     * @param recipient Address of payment recipient
     * @param amount Amount of USDC to send (in wei, 18 decimals)
     * @param note Optional payment note/memo (max 256 chars)
     * @dev User must have approved this contract to spend USDC
     *
     * Example:
     * - amount = 100e6 means 100 USDC
     * - Check decimals of token being used
     */
    function sendPayment(
        address recipient,
        uint256 amount,
        string memory note
    )
        external
        nonReentrant
        validAmount(amount)
        validRecipient(recipient)
        validNote(note)
    {
        // Calculate fee
        uint256 fee = calculateFee(amount);
        uint256 totalAmount = amount + fee;

        // Check user's balance
        uint256 userBalance_m = usdc.balanceOf(msg.sender);
        if (userBalance_m < totalAmount) revert InsufficientBalance();

        // Check allowance
        uint256 allowance = usdc.allowance(msg.sender, address(this));
        if (allowance < totalAmount) revert NotEnoughApproval();

        // Transfer USDC from sender to recipient
        usdc.safeTransferFrom(msg.sender, recipient, amount);

        // Transfer fee to fee recipient if fee > 0
        if (fee > 0 && feeRecipient != address(0)) {
            usdc.safeTransferFrom(msg.sender, feeRecipient, fee);
            emit FeeCollected(msg.sender, fee, block.timestamp);
        }

        // Record transaction for sender
        userTransactions[msg.sender].push(
            Transaction({
                from: msg.sender,
                to: recipient,
                amount: amount,
                note: note,
                timestamp: block.timestamp,
                fee: fee,
                isReceived: false
            })
        );

        // Record transaction for recipient (in their received history)
        userTransactions[recipient].push(
            Transaction({
                from: msg.sender,
                to: recipient,
                amount: amount,
                note: note,
                timestamp: block.timestamp,
                fee: 0, // Recipient doesn't pay fee
                isReceived: true
            })
        );

        // Update balance tracking
        userBalance[msg.sender] -= totalAmount;
        userBalance[recipient] += amount;

        // Update global stats
        totalTransferredAmount += amount;
        totalTransactions += 1;

        // Emit events
        emit PaymentSent(
            msg.sender,
            recipient,
            amount,
            fee,
            note,
            block.timestamp
        );
        emit PaymentReceived(
            msg.sender,
            recipient,
            amount,
            0,
            note,
            block.timestamp
        );
    }

    /**
     * @notice Send payment to merchant (for ecommerce/business payments)
     * @param merchant Address of merchant receiving payment
     * @param amount Amount to pay
     * @param orderId Optional order ID for reference
     * @dev Similar to sendPayment but optimized for merchant workflows
     */
    function sendMerchantPayment(
        address merchant,
        uint256 amount,
        string memory orderId
    )
        external
        nonReentrant
        validAmount(amount)
        validRecipient(merchant)
        validNote(orderId)
    {
        // Calculate fee
        uint256 fee = calculateFee(amount);
        uint256 totalAmount = amount + fee;

        // Verify balance and allowance
        if (usdc.balanceOf(msg.sender) < totalAmount)
            revert InsufficientBalance();
        if (usdc.allowance(msg.sender, address(this)) < totalAmount)
            revert NotEnoughApproval();

        // Transfer payment
        usdc.safeTransferFrom(msg.sender, merchant, amount);

        // Transfer fee
        if (fee > 0 && feeRecipient != address(0)) {
            usdc.safeTransferFrom(msg.sender, feeRecipient, fee);
        }

        // Record transaction
        userTransactions[msg.sender].push(
            Transaction({
                from: msg.sender,
                to: merchant,
                amount: amount,
                note: orderId,
                timestamp: block.timestamp,
                fee: fee,
                isReceived: false
            })
        );

        userTransactions[merchant].push(
            Transaction({
                from: msg.sender,
                to: merchant,
                amount: amount,
                note: orderId,
                timestamp: block.timestamp,
                fee: 0,
                isReceived: true
            })
        );

        // Update stats
        totalTransferredAmount += amount;
        totalTransactions += 1;

        emit PaymentSent(msg.sender, merchant, amount, fee, orderId, block.timestamp);
        emit PaymentReceived(msg.sender, merchant, amount, 0, orderId, block.timestamp);
    }

    // ============ VIEW FUNCTIONS ============

    /**
     * @notice Get user's transaction history
     * @param user Address to query
     * @return Array of transactions for the user
     */
    function getTransactionHistory(address user)
        external
        view
        returns (Transaction[] memory)
    {
        return userTransactions[user];
    }

    /**
     * @notice Get paginated transaction history
     * @param user Address to query
     * @param startIndex Start index in history array
     * @param count Number of transactions to return
     * @return Array of requested transactions
     */
    function getTransactionHistoryPaginated(
        address user,
        uint256 startIndex,
        uint256 count
    ) external view returns (Transaction[] memory) {
        Transaction[] memory allTransactions = userTransactions[user];
        uint256 total = allTransactions.length;

        if (startIndex >= total) {
            return new Transaction[](0);
        }

        uint256 endIndex = startIndex + count;
        if (endIndex > total) {
            endIndex = total;
        }

        Transaction[] memory result = new Transaction[](endIndex - startIndex);

        for (uint256 i = startIndex; i < endIndex; i++) {
            result[i - startIndex] = allTransactions[i];
        }

        return result;
    }

    /**
     * @notice Get transaction count for user
     * @param user Address to query
     * @return Number of transactions
     */
    function getTransactionCount(address user) external view returns (uint256) {
        return userTransactions[user].length;
    }

    /**
     * @notice Get USDC balance of user
     * @param user Address to check
     * @return USDC balance
     */
    function getBalance(address user) external view returns (uint256) {
        return usdc.balanceOf(user);
    }

    /**
     * @notice Calculate transaction fee
     * @param amount Transaction amount
     * @return Fee amount
     */
    function calculateFee(uint256 amount) public view returns (uint256) {
        if (feePercentage == 0) return 0;
        return (amount * feePercentage) / 10000;
    }

    /**
     * @notice Get contract statistics
     * @return totalTransacted Total value transferred
     * @return totalTx Total transaction count
     * @return usdcAddress Address of USDC token
     */
    function getContractStats()
        external
        view
        returns (
            uint256 totalTransacted,
            uint256 totalTx,
            address usdcAddress
        )
    {
        return (totalTransferredAmount, totalTransactions, address(usdc));
    }

    // ============ ADMIN FUNCTIONS ============

    /**
     * @notice Update fee percentage (owner only)
     * @param newPercentage New fee percentage in basis points (100 = 0.01%)
     * @dev Only owner can call this
     */
    function setFeePercentage(uint256 newPercentage) external onlyOwner {
        require(newPercentage <= 500, "Fee too high (max 5%)");
        uint256 oldPercentage = feePercentage;
        feePercentage = newPercentage;
        emit FeePercentageUpdated(oldPercentage, newPercentage);
    }

    /**
     * @notice Update fee recipient address (owner only)
     * @param newRecipient New fee recipient address
     */
    function setFeeRecipient(address newRecipient) external onlyOwner {
        require(newRecipient != address(0), "Invalid recipient");
        address oldRecipient = feeRecipient;
        feeRecipient = newRecipient;
        emit FeeRecipientUpdated(oldRecipient, newRecipient);
    }

    /**
     * @notice Withdraw collected fees (owner only)
     * @param amount Amount to withdraw
     */
    function withdrawFees(uint256 amount) external onlyOwner nonReentrant {
        uint256 contractBalance = usdc.balanceOf(address(this));
        require(amount <= contractBalance, "Insufficient contract balance");
        usdc.safeTransfer(msg.sender, amount);
    }

    // ============ EMERGENCY FUNCTIONS ============

    /**
     * @notice Emergency function to recover stuck tokens
     * @param token Token address to recover
     * @param amount Amount to recover
     * @dev Only owner, for emergency use only
     */
    function emergencyWithdraw(address token, uint256 amount)
        external
        onlyOwner
        nonReentrant
    {
        IERC20(token).safeTransfer(msg.sender, amount);
    }

    // ============ RECEIVE FUNCTION ============

    /**
     * @notice Allow contract to receive USDC directly
     */
    receive() external payable {
        revert("ArcPay does not accept ETH");
    }
}
