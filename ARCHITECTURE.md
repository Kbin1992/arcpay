# ArcPay - Arc Network Testnet Payment dApp
## Complete Architecture Overview

### 🎯 Project Summary
ArcPay is a beginner-friendly, UPI-style stablecoin payment application built on Arc Network Testnet. It enables peer-to-peer USDC transfers with QR code support, merchant payments, and transaction history.

---

## 📋 Official Arc Network Testnet Configuration

### Network Details
| Parameter | Value |
|-----------|-------|
| **Network Name** | Arc Testnet |
| **Chain ID** | 5042002 |
| **Native Gas Token** | USDC (18 decimals) |
| **RPC URL** | https://rpc.testnet.arc.network |
| **WebSocket URL** | wss://rpc.testnet.arc.network |
| **Block Explorer** | https://testnet.arcscan.app |
| **Faucet** | https://faucet.circle.com |
| **Network Status** | https://status.arc.network |

### Arc Testnet Characteristics
- ✅ **USDC as Native Gas Token**: Eliminates crypto volatility in transaction fees
- ✅ **Sub-second Finality**: Malachite consensus engine delivers deterministic finality
- ✅ **EVM Compatible**: Full Solidity smart contract support
- ✅ **MetaMask Support**: Full compatibility with MetaMask and major wallets
- ✅ **Circle Integration**: Direct access to Circle's stablecoin infrastructure
- ✅ **Developer Friendly**: Pre-audited contract templates available

### Supported Wallets on Arc Testnet
- ✅ MetaMask
- ✅ Rabby
- ✅ Coinbase Wallet
- ✅ Rainbow
- ✅ Ledger
- ✅ Fireblocks
- ✅ Privy
- ✅ Turnkey

---

## 🏗️ Complete Technology Stack

### Frontend
- **Framework**: Next.js 14 (App Router)
- **Styling**: Tailwind CSS + Custom Components
- **Web3 Library**: ethers.js v6
- **State Management**: React Hooks + Context API
- **QR Code**: qrcode.react (generator) + jsQR (scanner)
- **UI Components**: Headless UI, Radix UI
- **Icons**: React Icons
- **HTTP Client**: Axios

### Smart Contracts
- **Language**: Solidity 0.8.20
- **Development**: Hardhat (recommended for Arc)
- **Testing**: Hardhat Test (Chai + Ethers)
- **Standards**: ERC-20 (Circle's USDC)
- **Security**: OpenZeppelin v4.9

### Backend/Deployment
- **Smart Contract Deployment**: Hardhat Ethers
- **Network Interaction**: ethers.js RPC
- **Gas Management**: Native USDC tokens
- **Contract Verification**: Blockscout Explorer

### Development Tools
- **Package Manager**: npm or yarn
- **Node Version**: 18+ (LTS recommended)
- **Environment**: .env.local for sensitive data
- **Build Tool**: Next.js built-in (Webpack)
- **Testing**: Jest + Hardhat Test

---

## 📁 Project Directory Structure

```
arcpay/
├── contracts/                  # Smart Contracts
│   ├── ArcPay.sol            # Main payment contract
│   ├── interfaces/            # Contract interfaces
│   │   └── IUSDC.sol         # USDC interface (minimal)
│   └── mocks/                # Mock contracts for testing
│       └── MockUSDC.sol      # Mock USDC for testnet
│
├── frontend/                   # Next.js Frontend
│   ├── app/                   # Next.js app directory
│   │   ├── layout.tsx         # Root layout
│   │   ├── page.tsx           # Home page
│   │   ├── send/              # Send payment page
│   │   │   └── page.tsx
│   │   ├── merchant/          # Merchant receive page
│   │   │   └── page.tsx
│   │   ├── history/           # Transaction history
│   │   │   └── page.tsx
│   │   └── api/               # API routes (optional backend)
│   │       └── transactions/
│   │           └── route.ts
│   │
│   ├── components/            # React Components
│   │   ├── WalletConnect.tsx    # Wallet connection
│   │   ├── PaymentForm.tsx      # Send payment form
│   │   ├── QRGenerator.tsx      # QR code generation
│   │   ├── QRScanner.tsx        # QR code scanner
│   │   ├── TransactionHistory.tsx
│   │   ├── MerchantPayment.tsx  # Merchant page
│   │   └── StatusIndicators.tsx # Loading/error states
│   │
│   ├── hooks/                 # Custom React Hooks
│   │   ├── useWallet.ts       # Wallet connection logic
│   │   ├── useArcPay.ts       # Contract interaction
│   │   └── useTransactions.ts # Transaction management
│   │
│   ├── context/               # React Context
│   │   ├── WalletContext.tsx  # Wallet state
│   │   └── TransactionContext.tsx
│   │
│   ├── lib/                   # Utility Functions
│   │   ├── constants.ts       # Configuration constants
│   │   ├── contracts.ts       # Contract ABIs and addresses
│   │   ├── Web3Service.ts     # Web3 utilities
│   │   └── formatters.ts      # Data formatting utilities
│   │
│   ├── styles/                # Global styles
│   │   └── globals.css        # Tailwind CSS imports
│   │
│   ├── public/                # Static assets
│   │   ├── images/
│   │   └── icons/
│   │
│   ├── package.json
│   ├── tsconfig.json
│   ├── tailwind.config.ts
│   └── next.config.ts
│
├── hardhat/                    # Hardhat Configuration
│   ├── hardhat.config.ts      # Hardhat setup
│   ├── .env.example           # Environment template
│   ├── scripts/               # Deployment scripts
│   │   ├── deploy.ts          # Main deployment
│   │   └── verify.ts          # Contract verification
│   │
│   └── test/                  # Contract tests
│       └── ArcPay.test.ts
│
├── docs/                       # Documentation
│   ├── SETUP.md               # Setup instructions
│   ├── DEPLOYMENT.md          # Deployment guide
│   ├── TROUBLESHOOTING.md     # Common issues
│   └── API.md                 # Contract API docs
│
├── .env.example               # Environment variables template
├── README.md                  # Project README
└── package.json               # Root package configuration
```

---

## 🔄 Data Flow Architecture

### 1. **Wallet Connection Flow**
```
User → MetaMask Extension
  ↓
Frontend: useWallet Hook
  ↓
Connect EthersJS Provider
  ↓
Update WalletContext with:
  - Address
  - Balance
  - Network ID
  ↓
Display Connected State
```

### 2. **Payment Processing Flow**
```
User enters:
  - Recipient address
  - Amount
  - Optional note
    ↓
Frontend validates input
    ↓
Estimate gas (USDC fee)
    ↓
User approves transaction
    ↓
Contract execution:
  - Caller transfers USDC
  - Event emitted
    ↓
Transaction hashed
    ↓
Poll for confirmation
    ↓
Update UI with status
    ↓
Store in transaction history
```

### 3. **QR Code Flow**
**Generation:**
- User clicks "Generate QR"
- Frontend creates data: `arcpay:recipient@chainId:amount`
- QR code generated with qrcode.react
- User shares code

**Scanning:**
- User opens camera/QR scanner
- jsQR decodes data
- Auto-fills payment form
- User confirms and sends

### 4. **Transaction History Flow**
```
Smart Contract Events
    ↓
Frontend Listens to Logs
    ↓
localStorage (client-side cache)
    ↓
Optional: Send to Backend API
    ↓
Display in UI
```

---

## 🔐 Smart Contract Architecture

### Main Contract: ArcPay.sol

**Core Functions:**
```solidity
// Initialize with USDC token address
constructor(address usdc)

// Send stablecoins to recipient
function sendPayment(
  address recipient,
  uint256 amount,
  string calldata note
) external

// Receive payments (for merchants)
function receivePayment(
  address payer,
  uint256 amount,
  string calldata note
) external

// Get transaction history (view only)
function getTransactionHistory(
  address user,
  uint256 startIndex,
  uint256 count
) external view returns (Transaction[])

// Check balance
function getBalance(address user) external view returns (uint256)
```

**Events:**
```solidity
event PaymentSent(
  indexed address from,
  indexed address to,
  uint256 amount,
  string note,
  uint256 timestamp
);

event PaymentReceived(
  indexed address from,
  indexed address to,
  uint256 amount,
  string note,
  uint256 timestamp
);
```

**Storage Optimization:**
- Use mappings for O(1) lookups
- Store events on-chain (queryable via logs)
- Minimal state variables
- Gas-efficient array management

---

## 🎨 Frontend Component Architecture

### Pages
1. **Home Page** - Dashboard with wallet status, balance, quick actions
2. **Send Page** - Payment form, amount input, recipient selector
3. **Merchant Page** - Payment receive, merchant details, settlement
4. **History Page** - Transaction list, filtering, export

### Key Components
```typescript
// Wallet Management
<WalletConnect />
  - Connect button
  - Displays: address, balance, network
  - Handles MetaMask requests

// Payment UI
<PaymentForm />
  - Recipient input (address or ENS)
  - Amount input with USDC symbol
  - Optional note/memo
  - Send button with loading state

// QR Support
<QRGenerator />
  - Payment request encoding
  - QR code display
  - Share functionality

<QRScanner />
  - Camera access
  - Real-time decoding
  - Auto-fill payment form

// History
<TransactionHistory />
  - Recent transactions list
  - Filtering (sent/received)
  - Detail modals
```

---

## 🔌 API Integration Points

### ethers.js Integration
```typescript
// Connect to Arc Network
const provider = new ethers.JsonRpcProvider(RPC_URL);

// Get signer (user's account)
const signer = await provider.getSigner();

// Contract interaction
const contract = new ethers.Contract(
  contractAddress,
  contractABI,
  signer
);

// Send payment
await contract.sendPayment(recipient, amount, note);
```

### Event Listening
```typescript
// Listen to PaymentSent events
contract.on(
  "PaymentSent",
  (from, to, amount, note, event) => {
    // Update transaction history
  }
);

// Query past events
const events = await contract.queryFilter(
  contract.filters.PaymentSent(),
  startBlock,
  endBlock
);
```

---

## 🚀 Deployment Architecture

### Smart Contract Deployment
**Steps:**
1. Compile Solidity → ABI + Bytecode
2. Fund deployer wallet with test USDC (from faucet)
3. Execute deployment script via Hardhat
4. Contract deployed to Arc Testnet
5. Store contract address in frontend env vars
6. Update contract ABI in frontend

### Frontend Deployment
**Options:**
1. **Vercel** - Recommended for Next.js
   - Connect GitHub repo
   - Auto-deploy on push
   - Environment variables stored securely

2. **Self-hosted**
   - Build: `npm run build`
   - Deploy to own server
   - Environment variables via .env.local

---

## 🔐 Security Considerations

### Smart Contract Security
- ✅ Use OpenZeppelin IERC20 standard
- ✅ Input validation for amounts
- ✅ Prevent reentrancy (USDC is trusted, not custom token)
- ✅ Access control for sensitive functions
- ✅ Check return values from external calls

### Frontend Security
- ✅ Never store private keys in frontend
- ✅ Always use MetaMask/wallet provider for signing
- ✅ Validate user inputs before sending
- ✅ Display transaction hashes for verification
- ✅ Use HTTPS only in production

### Network Security
- ✅ Use official Arc RPC URL
- ✅ Verify contract address on deployment
- ✅ Check network ID before transactions
- ✅ Timeout long-running requests

---

## 📊 Performance Optimization

### Gas Efficiency
- Use `external` for public functions
- Batch operations where possible
- Minimize state changes
- Pre-compute off-chain when feasible

### Frontend Performance
- Code splitting per route
- Image optimization with Next.js Image
- Lazy load heavy components
- Cache transaction data locally
- Debounce contract queries

### Network Optimization
- Batch RPC calls
- Cache contract ABIs
- Reuse providers (singleton pattern)
- Use WebSockets for real-time updates

---

## 🧪 Testing Strategy

### Unit Tests
- Contract function tests
- Edge cases (zero amounts, invalid addresses)
- Event emission verification
- Gas usage profiling

### Integration Tests
- Full payment flow
- Wallet connection
- Event listening
- Error handling

### Manual Testing
- MetaMask integration
- QR code generation/scanning
- Mobile responsiveness
- Transaction confirmation

---

## 📱 Mobile & iPad Optimization

### Responsive Design
- Mobile-first approach
- Touch-friendly buttons (48px minimum)
- Full-screen modals on mobile
- Horizontal scrolling for tables

### iPad Features
- Split-view support
- Landscape orientation
- Keyboard shortcuts
- Clipboard integration for addresses

### Accessibility
- WCAG 2.1 AA compliance
- Semantic HTML
- ARIA labels
- Keyboard navigation

---

## 🔄 State Management Architecture

### Wallet State
```typescript
{
  address: string | null
  balance: BigNumber
  isConnected: boolean
  network: {
    chainId: number
    name: string
  }
  error: string | null
}
```

### Transaction State
```typescript
{
  transactions: Transaction[]
  loading: boolean
  error: string | null
  filter: 'all' | 'sent' | 'received'
  pagination: {
    current: number
    total: number
  }
}
```

---

## 🛠️ Development Workflow

### Setup Phase
1. Clone repository
2. Install dependencies (contracts + frontend)
3. Configure .env files
4. Deploy smart contract
5. Update frontend config
6. Start development server

### Development Phase
1. Feature branch from main
2. Implement component/function
3. Test locally with testnet
4. Create pull request
5. Review and merge
6. Deploy to staging

### Production Phase
1. Tag release
2. Build frontend
3. Deploy to production
4. Monitor and support

---

## 📈 Scalability Considerations

### Current Design (Testnet)
- Suitable for: Development, testing, education
- Expected: 100s of users
- Limitations: Public testnet instability

### Future Mainnet Scaling
- Consider: Indexing service (The Graph)
- Implement: Caching layer (Redis)
- Add: Rate limiting and API quotas
- Scale: Separate backend services

---

## 🎓 Learning Path for Beginners

### Recommended Order
1. Understand Arc Network basics
2. Set up MetaMask with Arc Testnet
3. Deploy smart contract
4. Test contract with Remix
5. Build wallet connection component
6. Implement payment form
7. Add event listening
8. Build history page
9. Add QR code support
10. Test full flow on mobile

---

## 📚 Resources

### Arc Network
- **Docs**: https://docs.arc.network
- **Status**: https://status.arc.network
- **Explorer**: https://testnet.arcscan.app
- **Faucet**: https://faucet.circle.com
- **Discord**: https://discord.com/invite/buildonarc

### Tools
- **Hardhat**: https://hardhat.org
- **ethers.js**: https://docs.ethers.org
- **Next.js**: https://nextjs.org/docs
- **Tailwind**: https://tailwindcss.com/docs

### Learning
- **Solidity**: https://docs.soliditylang.org
- **OpenZeppelin**: https://docs.openzeppelin.com
- **Web3 Development**: https://ethereum.org/developers

---

## ✅ Checklist for Completion

### Smart Contract
- [ ] ArcPay.sol implemented
- [ ] All functions tested
- [ ] Deployed to Arc Testnet
- [ ] Address stored in config
- [ ] ABI exported to frontend

### Frontend
- [ ] Next.js project scaffolded
- [ ] All pages created
- [ ] All components implemented
- [ ] Styling complete
- [ ] Responsive design verified

### Integration
- [ ] Wallet connection works
- [ ] Payment sending works
- [ ] QR code generation works
- [ ] QR code scanning works
- [ ] Transaction history works

### Documentation
- [ ] README completed
- [ ] Setup guide written
- [ ] Deployment steps documented
- [ ] Troubleshooting guide created
- [ ] Code commented

### Testing
- [ ] Contract unit tests pass
- [ ] Full flow tested on testnet
- [ ] Mobile testing completed
- [ ] Error handling verified
- [ ] Gas optimization checked

---

## 🚀 Next Steps

1. Follow SETUP.md for project initialization
2. Deploy smart contract using DEPLOYMENT.md
3. Start frontend development server
4. Test with Arc Testnet MetaMask setup
5. Deploy to Vercel or self-hosted platform
6. Share with community!

---

**Version**: 1.0
**Last Updated**: May 2026
**Status**: Production Ready for Testnet
