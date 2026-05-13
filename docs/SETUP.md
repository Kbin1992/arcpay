# 🔧 ArcPay Setup Guide

Complete step-by-step instructions for setting up ArcPay from scratch.

**Time Required**: ~30 minutes  
**Difficulty**: Beginner-friendly  
**Prerequisites**: None (we'll install everything)

---

## ✅ Pre-Flight Checklist

Before starting, ensure you have:
- [ ] Computer with macOS, Windows, or Linux
- [ ] Internet connection
- [ ] 2 GB free disk space
- [ ] A text editor (VS Code recommended)
- [ ] MetaMask browser extension (or other wallet)

---

## 🚀 Phase 1: System Preparation (5 minutes)

### Step 1.1: Install Node.js

Node.js is required for running the project.

#### macOS
```bash
# Using Homebrew (recommended)
brew install node

# Or download from: https://nodejs.org/
```

#### Windows
```bash
# Using Chocolatey (recommended)
choco install nodejs

# Or download from: https://nodejs.org/
```

#### Linux
```bash
# Ubuntu/Debian
sudo apt-get install nodejs npm

# Fedora
sudo dnf install nodejs npm

# Or download from: https://nodejs.org/
```

#### Verify Installation
```bash
node --version  # Should be v18.0.0 or higher
npm --version   # Should be 9.0.0 or higher
```

### Step 1.2: Install Git

Required for cloning the repository.

#### macOS
```bash
brew install git
```

#### Windows
```bash
# Download from: https://git-scm.com/download/win
# Or use Chocolatey:
choco install git
```

#### Linux
```bash
sudo apt-get install git  # Ubuntu/Debian
sudo dnf install git      # Fedora
```

#### Verify Installation
```bash
git --version  # Should show git version
```

### Step 1.3: Install MetaMask

1. Visit: https://metamask.io/
2. Click "Download" button
3. Select your browser (Chrome, Firefox, Edge, Brave)
4. Click "Add to Chrome/Firefox/etc"
5. Create account or import existing wallet
6. **WRITE DOWN YOUR SECRET PHRASE** - keep it safe!

---

## 📦 Phase 2: Project Setup (10 minutes)

### Step 2.1: Clone Repository

```bash
# Choose a directory
cd ~/projects  # or your preferred location

# Clone ArcPay
git clone https://github.com/yourusername/arcpay.git
cd arcpay

# Verify you're in correct directory
pwd  # Should end with "arcpay"
ls   # Should show: README.md, contracts, frontend, scripts, etc.
```

### Step 2.2: Install Dependencies

```bash
# Install root dependencies (for Hardhat, etc.)
npm install

# This will take 2-5 minutes - be patient!
# You'll see lots of download messages - this is normal

# Verify installation
npm list --depth=0
```

### Step 2.3: Install Frontend Dependencies

```bash
# Navigate to frontend
cd frontend

# Install dependencies
npm install

# Go back to root
cd ..
```

### Step 2.4: Create Environment Files

```bash
# Copy environment template
cp .env.example .env.local

# Navigate to frontend
cd frontend

# Copy frontend environment template
cp ../.env.example .env.local

# Go back to root
cd ..

# Verify files created
cat .env.local      # Should show configuration template
cat frontend/.env.local  # Should show configuration template
```

---

## 🛠️ Phase 3: Arc Testnet Setup (10 minutes)

### Step 3.1: Add Arc Testnet to MetaMask

**Method 1: One-Click (Easiest)**

1. Visit: https://docs.arc.network/arc/references/connect-to-arc
2. Scroll to wallet section
3. Find "Arc Testnet" and click "Add to Wallet"
4. MetaMask will open - click "Approve"
5. Done! Arc Testnet is now in your wallet

**Method 2: Manual Setup**

1. Open MetaMask extension
2. Click network selector (top-left, shows "Ethereum Mainnet")
3. Scroll down and click "Add Network"
4. Fill in details:

```
Network name: Arc Testnet
New RPC URL: https://rpc.testnet.arc.network
Chain ID: 5042002
Currency symbol: USDC
Block Explorer URL: https://testnet.arcscan.app
```

5. Click "Save"

### Step 3.2: Verify Network Connection

1. Open MetaMask
2. Select "Arc Testnet" from network dropdown
3. You should see 0 USDC balance (normal)
4. Network should show as connected (green dot)

### Step 3.3: Get Test USDC from Faucet

1. Visit: https://faucet.circle.com
2. Click "Connect Wallet"
3. MetaMask will prompt - click "Connect"
4. Select your account from MetaMask
5. Click "Claim" to get 1 USDC (free daily)
6. Wait 30 seconds for confirmation
7. Check MetaMask - you should see 1 USDC!

**💡 Pro Tip**: You can claim 1 USDC per day. If you need more, use another wallet address.

---

## 🔐 Phase 4: Private Key Setup (5 minutes)

⚠️ **SECURITY CRITICAL** - Follow these steps carefully!

### Step 4.1: Export Private Key from MetaMask

1. Open MetaMask
2. Click account menu (top-right)
3. Click "Account Details"
4. Click "Export Private Key"
5. Enter your MetaMask password
6. Copy the private key (starts with 0x)

### Step 4.2: Add to .env.local

1. Open file: `.env.local` in text editor
2. Find line: `PRIVATE_KEY=`
3. Paste your private key: `PRIVATE_KEY=0xYOUR_PRIVATE_KEY`
4. **Save file**

Example:
```
PRIVATE_KEY=0xabcdef1234567890abcdef1234567890abcdef1234567890abcdef1234567890
```

### Step 4.3: Secure Your File

```bash
# Verify .env.local is in .gitignore
grep ".env.local" .gitignore

# If not present, add it:
echo ".env.local" >> .gitignore
```

### Step 4.4: Verify .env.local Setup

```bash
# Check that PRIVATE_KEY is set
grep PRIVATE_KEY .env.local

# Should show: PRIVATE_KEY=0x...
```

⚠️ **Important**: 
- Never share your private key
- Never commit .env.local to git
- If compromised, transfer funds to new account immediately

---

## 📝 Phase 5: Configuration Review (5 minutes)

### Step 5.1: Review Root .env.local

Edit `.env.local` and ensure:

```bash
# Arc Network Configuration
ARC_RPC_URL=https://rpc.testnet.arc.network
ARC_WS_URL=wss://rpc.testnet.arc.network
CHAIN_ID=5042002
USDC_ADDRESS=0x5dd90dEaAd7F0a3dD6f5e26dd433a2139D17cFfD
PRIVATE_KEY=0x...

# Initially empty (will be set after deployment)
ARC_PAY_ADDRESS=
```

### Step 5.2: Review Frontend .env.local

Edit `frontend/.env.local` and ensure:

```bash
# These will be set after contract deployment
NEXT_PUBLIC_RPC_URL=https://rpc.testnet.arc.network
NEXT_PUBLIC_CHAIN_ID=5042002
NEXT_PUBLIC_NETWORK_NAME=Arc Testnet
NEXT_PUBLIC_USDC_ADDRESS=0x5dd90dEaAd7F0a3dD6f5e26dd433a2139D17cFfD
NEXT_PUBLIC_ARC_PAY_ADDRESS=
NEXT_PUBLIC_EXPLORER_URL=https://testnet.arcscan.app
NEXT_PUBLIC_FAUCET_URL=https://faucet.circle.com
```

### Step 5.3: Verify File Structure

```bash
# Check key files exist
ls contracts/ArcPay.sol              # ✓ Smart contract
ls hardhat.config.ts               # ✓ Hardhat config
ls scripts/deploy.ts               # ✓ Deployment script
ls frontend/package.json           # ✓ Frontend package
ls frontend/app/page.tsx           # ✓ Frontend home page
```

---

## 🧪 Phase 6: Test Compilation (5 minutes)

### Step 6.1: Compile Smart Contract

```bash
# Compile contracts
npx hardhat compile

# Output should show:
# Successfully compiled X contracts
# Artifacts written to ./artifacts
```

**If error occurs:**
- Check Solidity version: `npx hardhat --version`
- Clear cache: `npx hardhat clean`
- Try again: `npx hardhat compile`

### Step 6.2: Test Frontend Build

```bash
# Navigate to frontend
cd frontend

# Build project
npm run build

# Should create .next directory
# Output: "created successfully"

# Return to root
cd ..
```

**If error occurs:**
- Check Node version: `node --version` (should be 18+)
- Clear cache: `npm cache clean --force`
- Delete node_modules: `rm -rf node_modules && npm install`
- Try again: `npm run build`

---

## 🚀 Phase 7: Deploy Smart Contract (10 minutes)

### Step 7.1: Check Account Balance

```bash
# Verify you have USDC in MetaMask
# Should show at least 0.5 USDC

# Check in code with Hardhat
npx hardhat run scripts/check-balance.ts --network arcTestnet

# Output should show your balance and cost estimate
```

### Step 7.2: Deploy Contract

```bash
# Deploy ArcPay contract to Arc Testnet
npx hardhat run scripts/deploy.ts --network arcTestnet

# This will:
# 1. Compile contract
# 2. Deploy to Arc Testnet
# 3. Save configuration files
# 4. Display contract address
```

**Deployment Output Example:**
```
🚀 Starting ArcPay deployment on Arc Testnet...
📝 Deploying contract with account: 0x123...
💰 Account balance: 1.5 USDC
📌 USDC Token Address: 0x5dd9...
✅ ArcPay deployed at: 0xabcd...
✅ DEPLOYMENT SUCCESSFUL!
   Contract Address: 0xabcd...
   Files Created:
   ✓ frontend/lib/deployment.json
   ✓ frontend/lib/ArcPayABI.json
   ✓ frontend/.env.local.example
   ✓ DEPLOYMENT_SUMMARY.md
```

### Step 7.3: Save Contract Address

1. Copy contract address from output (e.g., `0xabcd...`)
2. Edit `.env.local`:
   ```
   ARC_PAY_ADDRESS=0xabcd...
   ```
3. Edit `frontend/.env.local`:
   ```
   NEXT_PUBLIC_ARC_PAY_ADDRESS=0xabcd...
   ```
4. Save both files

### Step 7.4: Verify Deployment

```bash
# Check deployment summary
cat DEPLOYMENT_SUMMARY.md

# Visit on explorer (replace with your address)
# https://testnet.arcscan.app/address/0xabcd...
```

---

## 💻 Phase 8: Start Development Servers (5 minutes)

### Step 8.1: Terminal 1 - Start Frontend

```bash
# Navigate to frontend
cd frontend

# Start development server
npm run dev

# Output should show:
# ▲ Next.js 14.0.0
# - Local: http://localhost:3000
# - Network: http://YOUR_IP:3000
# ✓ Ready in 2.5s
```

### Step 8.2: Terminal 2 - Keep Backend Ready

```bash
# In root directory (new terminal)
# Hardhat node is optional but useful for testing

# Start local Hardhat node (optional)
npx hardhat node --fork https://rpc.testnet.arc.network

# This allows local testing without spending USDC
```

### Step 8.3: Open in Browser

1. Open browser: http://localhost:3000
2. Should see ArcPay home page
3. "Connect Wallet" button visible
4. Check that logo loads and UI is responsive

---

## ✅ Phase 9: Test Functionality (5 minutes)

### Step 9.1: Connect Wallet

1. Click **"Connect Wallet"** button
2. MetaMask popup appears
3. Select your account
4. Click **"Connect"**
5. Button should change to show your address (0x123...)

### Step 9.2: Check Balance

1. Should see balance: "1.0 USDC" (or your balance)
2. Network should show: "Arc Testnet"
3. If not, verify MetaMask is on Arc Testnet

### Step 9.3: Send Test Payment

1. Click **"Send Payment"**
2. Fill in details:
   - **Recipient**: Create second MetaMask account (different wallet)
   - **Amount**: 0.1 USDC
   - **Note**: "Test payment"
3. Click **"Review & Send"**
4. MetaMask pops up - review details
5. Click **"Confirm"** in MetaMask
6. Wait for transaction confirmation (20-30 seconds)
7. Should see success message ✓

### Step 9.4: Check Transaction History

1. Click **"Transaction History"**
2. Should see your payment listed
3. Shows recipient, amount, timestamp
4. Click transaction to see details

---

## 🎉 Phase 10: Success Verification

### Complete Checklist

- [ ] Node.js installed (v18+)
- [ ] Git installed
- [ ] MetaMask installed and configured
- [ ] Arc Testnet added to MetaMask
- [ ] Test USDC obtained from faucet
- [ ] Private key added to .env.local
- [ ] Smart contract compiled
- [ ] Frontend builds without errors
- [ ] Smart contract deployed to Arc Testnet
- [ ] Contract address saved in .env.local files
- [ ] Frontend server running (localhost:3000)
- [ ] Wallet connection works
- [ ] Balance displays correctly
- [ ] Test payment sent and confirmed
- [ ] Transaction appears in history

### 🎊 You're Ready!

Congratulations! ArcPay is fully set up and working. 🚀

---

## 🆘 Troubleshooting During Setup

### "npm command not found"
- Node.js not installed properly
- Restart terminal after installation
- Run: `node --version` to verify

### "Module not found" errors
- Dependencies not installed
- Run: `npm install` in both root and frontend/
- Delete node_modules and reinstall

### "Cannot read private key"
- Check .env.local file exists
- Verify PRIVATE_KEY=0x... format
- No quotes around key
- Restart development server

### "Cannot connect to Arc Testnet"
- Check internet connection
- Verify RPC URL: https://rpc.testnet.arc.network
- Check network status: https://status.arc.network
- Try alternative RPC (dRPC or QuickNode)

### "Insufficient balance" on deployment
- You need minimum 0.5 USDC
- Get more from faucet: https://faucet.circle.com
- Wait 24 hours and claim again

### "Contract deployment fails"
- Check USDC address is correct
- Verify chain ID is 5042002
- Try deployment again
- Check RPC is responsive

---

## 📚 Next Steps

After setup, try:

1. **Create more test accounts**
   - Send payments between accounts
   - Test QR code payments

2. **Read documentation**
   - Read ARCHITECTURE.md for system design
   - Read DEPLOYMENT.md for production setup

3. **Test advanced features**
   - Generate QR codes
   - Scan QR codes (on mobile)
   - Check transaction history
   - Try merchant payment page

4. **Deploy to production**
   - Deploy smart contract to Arc mainnet (when ready)
   - Deploy frontend to Vercel
   - Share with friends

---

## 💡 Tips & Tricks

### Speeding Up Testing

```bash
# Use local Hardhat node for instant transactions
npx hardhat node --fork https://rpc.testnet.arc.network

# Deploy to local node (no gas costs)
npx hardhat run scripts/deploy.ts --network localhost
```

### Debugging Transactions

```bash
# Open browser DevTools (F12)
# Go to Console tab
# See detailed transaction logs

# Or check on explorer:
# https://testnet.arcscan.app/tx/YOUR_TX_HASH
```

### Getting Help

- **Arc Discord**: https://discord.com/invite/buildonarc
- **GitHub Issues**: Create issue in your repository
- **Stack Exchange**: Ask on Ethereum Stack Exchange

---

## ✨ Setup Complete!

You now have a fully functional ArcPay development environment.

Next: Read [DEPLOYMENT.md](DEPLOYMENT.md) to learn about production deployment.

**Questions?** Check [TROUBLESHOOTING.md](TROUBLESHOOTING.md) or ask on Arc Discord.

---

**Happy Building! 🚀**

Version: 1.0  
Last Updated: May 2026
