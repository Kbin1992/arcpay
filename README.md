# 🔵 ArcPay - UPI-Style Stablecoin Payments on Arc Network

A beginner-friendly Web3 payment application for peer-to-peer stablecoin transfers, QR code payments, and merchant support on **Arc Network Testnet**.

[![Arc Network](https://img.shields.io/badge/Arc%20Network-Testnet-blue?logo=ethereum)](https://arc.network)
[![Solidity](https://img.shields.io/badge/Solidity-0.8.20-blue)](https://docs.soliditylang.org/)
[![Next.js](https://img.shields.io/badge/Next.js-14-black)](https://nextjs.org/)
[![License](https://img.shields.io/badge/License-MIT-green)](LICENSE)

---

## 🎯 What is ArcPay?

ArcPay is a **UPI-style stablecoin payment application** that makes it easy to:
- 💸 Send USDC to friends instantly
- 🏪 Accept merchant payments
- 📱 Use mobile-friendly interface (iPad optimized)
- 🔳 Share payments via QR codes
- 📊 Track transaction history
- ⚡ Pay with predictable USDC-based gas fees

**No crypto experience required!** ArcPay is designed for beginners with simple, intuitive UI.

---

## ✨ Key Features

| Feature | Description |
|---------|-------------|
| **🔐 Wallet Connection** | One-click MetaMask integration |
| **💰 Send Payments** | Instant USDC transfers with notes |
| **🏪 Merchant Support** | Accept business payments |
| **🔳 QR Codes** | Generate and scan payment requests |
| **📱 Mobile Optimized** | Full iPad and mobile support |
| **📊 Transaction History** | View all sent/received payments |
| **⚡ Low Fees** | Predictable USDC-denominated costs |
| **🌐 Multi-wallet** | MetaMask, Rabby, Coinbase Wallet |

---

## 🚀 Quick Start (5 minutes)

### Prerequisites
- **Node.js** 18+ ([Download](https://nodejs.org/))
- **MetaMask** browser extension ([Install](https://metamask.io/))
- **Arc Testnet** setup in MetaMask (instructions below)
- Test **USDC** from faucet (free daily claim)

### Step 1: Clone & Install

```bash
# Clone repository
git clone https://github.com/yourusername/arcpay.git
cd arcpay

# Install dependencies
npm install

# Copy environment template
cp .env.example .env.local
```

### Step 2: Set Up Arc Testnet in MetaMask

#### Quick Method (Recommended)
Visit: https://docs.arc.network/arc/references/connect-to-arc and click **Add to Wallet**

#### Manual Method
1. Open MetaMask → Settings → Networks → Add Network
2. Fill in details:
   - **Network Name**: Arc Testnet
   - **RPC URL**: https://rpc.testnet.arc.network
   - **Chain ID**: 5042002
   - **Currency Symbol**: USDC
   - **Explorer**: https://testnet.arcscan.app
3. Click **Save**

### Step 3: Get Test USDC

1. Visit: https://faucet.circle.com
2. Connect your MetaMask wallet
3. Click **Claim** (1 USDC per day, free)
4. Switch to Arc Testnet in MetaMask to see balance

### Step 4: Deploy Smart Contract

```bash
# Add your private key to .env.local
# (NEVER commit this file!)
# PRIVATE_KEY=your_private_key_here

# Deploy contract to Arc Testnet
npx hardhat run scripts/deploy.ts --network arcTestnet

# Output will show contract address and save files
```

### Step 5: Start Frontend

```bash
# Navigate to frontend
cd frontend

# Update environment variables with deployed contract address
# Edit .env.local with NEXT_PUBLIC_ARC_PAY_ADDRESS

# Start development server
npm run dev

# Open http://localhost:3000 in browser
```

### Step 6: Test the App

1. Open http://localhost:3000
2. Click **Connect Wallet**
3. Approve MetaMask connection
4. Click **Send Payment**
5. Enter recipient address and amount
6. Confirm transaction in MetaMask
7. Watch transaction appear in history!

---

## 📁 Project Structure

```
arcpay/
├── contracts/               # Smart Contracts (Solidity)
│   ├── ArcPay.sol          # Main payment contract
│   └── interfaces/         # Contract interfaces
│
├── frontend/               # Next.js Frontend Application
│   ├── app/                # Pages (Home, Send, Merchant, History)
│   ├── components/         # React Components
│   ├── hooks/              # Custom React Hooks
│   ├── lib/                # Utilities and Constants
│   └── styles/             # Tailwind CSS
│
├── scripts/                # Deployment & Testing Scripts
│   └── deploy.ts           # Contract deployment
│
├── docs/                   # Documentation
│   ├── SETUP.md            # Detailed setup guide
│   ├── DEPLOYMENT.md       # Deployment instructions
│   └── TROUBLESHOOTING.md  # Common issues
│
├── .env.example            # Environment template
├── hardhat.config.ts       # Hardhat configuration
└── README.md               # This file
```

---

## 🔧 Technology Stack

### Smart Contracts
- **Solidity 0.8.20** - Smart contract language
- **OpenZeppelin** - Secure contract libraries
- **Hardhat** - Development and testing framework
- **Arc Testnet** - EVM-compatible blockchain

### Frontend
- **Next.js 14** - React framework with App Router
- **TypeScript** - Type-safe JavaScript
- **Tailwind CSS** - Utility-first styling
- **ethers.js v6** - Ethereum/Web3 library
- **React Hooks** - State management

### Tools
- **MetaMask** - Wallet connection & signing
- **etherscan/Blockscout** - Block explorer
- **Circle Faucet** - Test USDC distribution

---

## 💡 How It Works

### Architecture Flow

```
┌─────────────────────────────────────────────┐
│         User's Browser (Frontend)           │
├─────────────────────────────────────────────┤
│  Next.js App (React + Tailwind CSS)         │
│  ├─ Wallet Connect (MetaMask)               │
│  ├─ Payment Form UI                         │
│  ├─ QR Code Generator/Scanner               │
│  └─ Transaction History Display             │
└────────────────┬────────────────────────────┘
                 │
                 │ ethers.js (Web3 Library)
                 ↓
┌─────────────────────────────────────────────┐
│    Arc Network Testnet Blockchain           │
├─────────────────────────────────────────────┤
│  ┌────────────────────────────────────────┐ │
│  │      ArcPay Smart Contract             │ │
│  │  ┌──────────────────────────────────┐  │ │
│  │  │  sendPayment()                   │  │ │
│  │  │  sendMerchantPayment()           │  │ │
│  │  │  getTransactionHistory()         │  │ │
│  │  │  getBalance()                    │  │ │
│  │  └──────────────────────────────────┘  │ │
│  │                                        │ │
│  │  ┌──────────────────────────────────┐  │ │
│  │  │  USDC Token (Circle)             │  │ │
│  │  │  Native Gas Token                │  │ │
│  │  └──────────────────────────────────┘  │ │
│  └────────────────────────────────────────┘ │
│                                             │
│  RPC Endpoint: https://rpc.testnet.arc.network │
│  Chain ID: 5042002                          │
│  Explorer: https://testnet.arcscan.app      │
└─────────────────────────────────────────────┘
```

### Payment Flow

```
1. User clicks "Send Payment"
                    ↓
2. Enters recipient address and amount
                    ↓
3. Frontend validates input and estimates gas
                    ↓
4. Shows transaction details to user
                    ↓
5. User clicks "Confirm"
                    ↓
6. MetaMask opens - user approves transaction
                    ↓
7. Smart contract receives request:
   - Validates sender has sufficient balance
   - Validates USDC allowance
   - Transfers USDC from sender to recipient
   - Emits PaymentSent event
                    ↓
8. Transaction included in block
                    ↓
9. Frontend detects transaction confirmation
                    ↓
10. Transaction appears in history
                    ↓
11. User sees success message ✓
```

---

## 📖 Detailed Guides

### Contract Deployment

```bash
# Step 1: Set private key in .env.local
PRIVATE_KEY=your_private_key_here

# Step 2: Deploy to Arc Testnet
npx hardhat run scripts/deploy.ts --network arcTestnet

# Step 3: Review output
# Shows contract address, ABI, and generated files

# Step 4: Verify contract (optional)
npx hardhat verify --network arcTestnet \
  YOUR_CONTRACT_ADDRESS \
  "0x5dd90dEaAd7F0a3dD6f5e26dd433a2139D17cFfD"
```

**Deployment Output Files:**
- `DEPLOYMENT_SUMMARY.md` - Deployment details
- `frontend/lib/deployment.json` - Contract config
- `frontend/lib/ArcPayABI.json` - Contract ABI
- `frontend/.env.local.example` - Environment vars

### Frontend Setup

```bash
cd frontend

# Install dependencies
npm install

# Create environment file
cp ../.env.example .env.local

# Update with your contract address
# NEXT_PUBLIC_ARC_PAY_ADDRESS=0x...

# Start development server
npm run dev

# Open http://localhost:3000
```

### Testing Payments

```bash
# Approve USDC for contract (first time only)
npx hardhat run scripts/approve.ts --network arcTestnet

# Send test payment
npx hardhat run scripts/test-payment.ts --network arcTestnet

# Check transaction history
npx hardhat run scripts/check-history.ts --network arcTestnet
```

---

## 🧪 Testing

### Unit Tests (Smart Contract)

```bash
# Run all tests
npx hardhat test

# Run specific test
npx hardhat test test/ArcPay.test.ts

# Run with gas report
REPORT_GAS=true npx hardhat test
```

### Integration Tests (Frontend)

```bash
cd frontend

# Run Jest tests
npm run test

# Watch mode
npm run test:watch

# Coverage report
npm run test:coverage
```

### Manual Testing Checklist

- [ ] Wallet connection works
- [ ] Balance displays correctly
- [ ] Can send USDC to another address
- [ ] Transaction appears in history
- [ ] QR code generates correctly
- [ ] QR code scanner works
- [ ] Merchant payment page loads
- [ ] Mobile UI is responsive
- [ ] iPad landscape mode works
- [ ] Error messages display correctly

---

## 🐛 Troubleshooting

### "Cannot find contract" / "Contract not live"

**Problem**: Frontend can't connect to deployed contract

**Solutions**:
1. Verify contract address in `.env.local`
2. Check contract is deployed: Visit `https://testnet.arcscan.app/address/YOUR_CONTRACT`
3. Ensure you're on Arc Testnet (Chain ID: 5042002)
4. Clear browser cache and restart dev server

### "User denied transaction" / MetaMask rejected

**Problem**: User canceled transaction in MetaMask

**Solutions**:
1. This is normal - user can cancel anytime
2. Check MetaMask for any warnings/errors
3. Verify recipient address is correct
4. Ensure sufficient USDC balance (including gas fees)

### "Insufficient balance" error

**Problem**: Don't have enough USDC to pay + gas fees

**Solutions**:
1. Get more test USDC from faucet: https://faucet.circle.com
2. Remember gas fees are in USDC (usually very small)
3. Check balance: https://testnet.arcscan.app and paste your address

### "Network mismatch" error

**Problem**: MetaMask connected to wrong network

**Solutions**:
1. Open MetaMask and check network dropdown
2. Select "Arc Testnet"
3. If not listed, add manually:
   - Settings → Networks → Add Network
   - Use details from https://docs.arc.network
4. Refresh page after switching networks

### "Transaction reverted"

**Problem**: Transaction failed on blockchain

**Solutions**:
1. Check transaction details on explorer: `https://testnet.arcscan.app/tx/YOUR_TX_HASH`
2. Look for revert reason in explorer
3. Common causes:
   - Insufficient USDC balance
   - Recipient address invalid
   - Contract paused (contact admin)
4. Try again with smaller amount

### "RPC connection failed"

**Problem**: Can't connect to Arc testnet RPC

**Solutions**:
1. Check internet connection
2. Verify RPC URL: https://rpc.testnet.arc.network
3. Try alternative RPC:
   - dRPC: https://arc-testnet.drpc.org
   - QuickNode: Check your dashboard
4. Check network status: https://status.arc.network

### MetaMask shows wrong balance

**Problem**: Balance not updating after payment

**Solutions**:
1. Refresh page (F5)
2. Click on MetaMask extension to sync
3. Close and reopen MetaMask
4. Wait a few seconds - blockchain takes time
5. Check balance on explorer for accurate info

---

## 📱 Mobile & iPad Optimization

ArcPay is fully optimized for mobile and iPad devices:

### Mobile Features
- ✅ Touch-friendly buttons (48px minimum)
- ✅ Auto-scaling text
- ✅ Full-screen modals
- ✅ Camera integration for QR scanning
- ✅ Clipboard shortcuts for address paste
- ✅ Responsive form inputs

### iPad Features
- ✅ Split-view support
- ✅ Landscape orientation support
- ✅ Larger touch targets
- ✅ Optimized for 9.7" and 12.9" screens
- ✅ Keyboard and mouse support

### Testing on Mobile

```bash
# Get your local IP
ipconfig getifaddr en0  # macOS
hostname -I            # Linux
ipconfig               # Windows

# Start dev server (accessible on network)
npm run dev

# On mobile/iPad: Visit http://YOUR_IP:3000
```

---

## 🔐 Security Best Practices

### Smart Contract Security
✅ Uses OpenZeppelin SafeERC20 for safe token transfers  
✅ ReentrancyGuard protection on critical functions  
✅ Input validation for all parameters  
✅ Access control for admin functions  
✅ Gas limit considerations  

### Frontend Security
✅ Never stores private keys  
✅ Always uses MetaMask for signing  
✅ Validates all user inputs  
✅ Uses HTTPS in production  
✅ Implements transaction timeouts  

### User Security
⚠️ **Never share your private key**  
⚠️ **Always verify transaction details**  
⚠️ **Double-check recipient addresses**  
⚠️ **Use testnet for testing only**  
⚠️ **Never use real money on testnet**  

---

## 🚀 Deployment Guide

### Deploy to Vercel (Recommended)

```bash
# 1. Push code to GitHub
git push origin main

# 2. Visit https://vercel.com
# 3. Click "Import Project"
# 4. Select your GitHub repository
# 5. Set environment variables:
#    NEXT_PUBLIC_ARC_PAY_ADDRESS=0x...
#    NEXT_PUBLIC_USDC_ADDRESS=0x...
# 6. Click "Deploy"

# Your app is live! 🎉
```

### Deploy to Self-Hosted Server

```bash
# 1. Build production bundle
cd frontend
npm run build

# 2. Export environment variables
export NEXT_PUBLIC_ARC_PAY_ADDRESS=0x...

# 3. Start server
npm run start

# 4. Use reverse proxy (nginx/Apache) with HTTPS

# Access at your domain
```

---

## 📊 Contract Statistics

### Gas Optimization
- Average sendPayment gas: ~150,000 - 200,000 (varies with note length)
- USDC approval gas: ~50,000
- Contract size: ~10 KB
- Optimization runs: 200

### Cost Estimates (Arc Testnet)
- Send payment (USDC): $0.01 - $0.05
- Approval (USDC): $0.01
- Merchant payment: $0.01 - $0.05

*Actual costs depend on current network usage*

---

## 🤝 Contributing

We welcome contributions! Please:

1. Fork the repository
2. Create feature branch: `git checkout -b feature/amazing-feature`
3. Commit changes: `git commit -m 'Add amazing feature'`
4. Push to branch: `git push origin feature/amazing-feature`
5. Open Pull Request

### Development Guidelines
- Follow existing code style
- Add tests for new features
- Update documentation
- Use TypeScript for type safety
- Test on Arc Testnet before PR

---

## 📝 Documentation

- **[ARCHITECTURE.md](ARCHITECTURE.md)** - Complete system architecture
- **[DEPLOYMENT.md](docs/DEPLOYMENT.md)** - Detailed deployment guide
- **[TROUBLESHOOTING.md](docs/TROUBLESHOOTING.md)** - Common issues & solutions
- **[API.md](docs/API.md)** - Smart contract API reference

---

## 🔗 Useful Links

### Arc Network
- 🌐 **Website**: https://www.arc.network
- 📚 **Documentation**: https://docs.arc.network
- 🔍 **Explorer**: https://testnet.arcscan.app
- 💰 **Faucet**: https://faucet.circle.com
- 📊 **Status**: https://status.arc.network
- 💬 **Discord**: https://discord.com/invite/buildonarc

### Developer Tools
- 🔧 **Hardhat**: https://hardhat.org
- 📚 **ethers.js**: https://docs.ethers.org
- ⚛️ **Next.js**: https://nextjs.org/docs
- 🎨 **Tailwind CSS**: https://tailwindcss.com/docs
- 🛡️ **OpenZeppelin**: https://docs.openzeppelin.com

### Learning Resources
- 📖 **Solidity**: https://docs.soliditylang.org
- 🌐 **Ethereum.org**: https://ethereum.org/developers
- 📺 **Web3 YouTube**: https://www.youtube.com/results?search_query=web3+development

---

## 📄 License

This project is licensed under the MIT License - see [LICENSE](LICENSE) file for details.

---

## ⭐ Show Your Support

If you find ArcPay helpful, please star the repository! ⭐

---

## 📧 Support & Feedback

- **Questions?** Ask on Arc Discord: https://discord.com/invite/buildonarc
- **Bug Report?** Open a GitHub issue
- **Feedback?** Start a discussion

---

## 🎓 Learning Resources for Beginners

### Blockchain Basics
1. Start with: [Ethereum.org Docs](https://ethereum.org/developers)
2. Learn Solidity: [Solidity Handbook](https://docs.soliditylang.org)
3. Understand ERC-20: [ERC-20 Standard](https://eips.ethereum.org/EIPS/eip-20)

### Web3 Development
1. ethers.js: [Documentation](https://docs.ethers.org)
2. MetaMask Integration: [Developer Docs](https://docs.metamask.io)
3. Smart Contract Testing: [Hardhat Guide](https://hardhat.org/tutorial)

### Frontend Development
1. React Basics: [React Docs](https://react.dev)
2. Next.js: [Next.js Tutorial](https://nextjs.org/learn)
3. TypeScript: [TypeScript Handbook](https://www.typescriptlang.org/docs)

---

**Made with ❤️ for Arc Network Community**

**Version**: 1.0.0  
**Last Updated**: May 2026  
**Status**: Production Ready for Testnet
