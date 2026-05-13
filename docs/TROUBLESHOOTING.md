# 🔧 ArcPay Troubleshooting Guide

Comprehensive guide for resolving common issues with ArcPay.

---

## 📋 Quick Diagnosis

**Use this flowchart to identify your issue:**

```
Is your issue related to:
├── 🔌 Connection/Network?
│   ├── Cannot connect to MetaMask
│   ├── Network mismatch error
│   ├── Cannot reach Arc testnet
│   └── RPC connection failed
├── 💳 Smart Contract/Blockchain?
│   ├── Deployment failed
│   ├── Transaction reverted
│   ├── Cannot find contract
│   └── Insufficient balance
├── 💻 Frontend/Application?
│   ├── App not loading
│   ├── Wallet connect not working
│   ├── QR code not generating
│   └── Transaction history empty
├── 📦 Installation/Setup?
│   ├── npm install failed
│   ├── Module not found
│   ├── Compilation errors
│   └── Build fails
└── 📱 Mobile/iPad Issues?
    ├── Camera not working
    ├── Touch not responsive
    └── Layout broken
```

---

## 🔌 Network & Connection Issues

### Issue: "Cannot Connect to MetaMask"

**Symptoms:**
- "Please install MetaMask" message
- "Connect Wallet" button not working
- MetaMask not recognized by browser

**Root Causes & Solutions:**

**1. MetaMask not installed**
```bash
# Solution: Install MetaMask extension
# Visit: https://metamask.io/
# Install for your browser (Chrome, Firefox, Edge, etc)
```

**2. MetaMask disabled in browser**
```
Solution:
1. Open browser extensions (chrome://extensions)
2. Find MetaMask
3. Toggle "Enabled" (should be blue)
4. Reload page
```

**3. MetaMask not unlocked**
```
Solution:
1. Click MetaMask icon
2. Enter password to unlock
3. Reload page
4. Try connecting again
```

**4. Browser privacy blocking**
```
Solution:
1. Check address bar for shield icon
2. Click shield → turn off blocking for this site
3. Reload page
4. Try connecting again
```

**5. Wrong browser profile**
```
Solution:
# MetaMask only works in profile where it's installed
# If using multiple profiles:
1. Switch to profile with MetaMask installed
2. Install MetaMask in current profile if needed
3. Try connecting again
```

---

### Issue: "Network Mismatch" / "Wrong Network"

**Symptoms:**
- Error: "Please switch to Arc Testnet"
- MetaMask shows "Ethereum Mainnet" not "Arc Testnet"
- Application not responding to transactions

**Root Causes & Solutions:**

**1. Arc Testnet not added to MetaMask**
```bash
# Solution: Add network manually

MetaMask → Settings → Networks → Add Network

Field               Value
Network name        Arc Testnet
RPC URL            https://rpc.testnet.arc.network
Chain ID           5042002
Currency symbol    USDC
Block explorer     https://testnet.arcscan.app

Click Save
```

**2. Wrong network selected**
```
Solution:
1. Open MetaMask
2. Click network dropdown (top-left)
3. Select "Arc Testnet"
4. Reload page
```

**3. Network added with wrong details**
```
Solution:
1. MetaMask → Settings → Networks
2. Find "Arc Testnet"
3. Delete the network
4. Add again with correct details (see above)
```

**4. Using browser without MetaMask setup**
```
Solution:
# Ensure you're using the profile with MetaMask
# installed and configured
# Then reload page
```

---

### Issue: "Cannot Reach Arc Testnet" / "RPC Connection Failed"

**Symptoms:**
- Error: "Failed to fetch from RPC"
- Blank balance or "N/A"
- Transactions hang indefinitely
- "Network unreachable"

**Root Causes & Solutions:**

**1. Network temporarily down**
```bash
# Check status:
# Visit: https://status.arc.network

# If down, wait 15-30 minutes and try again
# If down for hours, use alternative RPC
```

**2. Primary RPC unresponsive**
```bash
# Solution: Use alternative RPC endpoints

Option 1: dRPC (recommended)
Update .env.local:
NEXT_PUBLIC_RPC_URL=https://arc-testnet.drpc.org

Option 2: QuickNode
# Get endpoint from: https://www.quicknode.com/
# Update .env.local with your endpoint
NEXT_PUBLIC_RPC_URL=https://your-quicknode-endpoint

Option 3: Try official again after 5 minutes
NEXT_PUBLIC_RPC_URL=https://rpc.testnet.arc.network
```

**3. Internet connection issue**
```bash
# Solution: Test connection

# Test internet
ping google.com

# Test RPC directly
curl -X POST https://rpc.testnet.arc.network \
  -H "Content-Type: application/json" \
  -d '{"jsonrpc":"2.0","method":"web3_clientVersion","params":[],"id":1}'

# Should return response (not connection error)
```

**4. Firewall blocking connection**
```bash
# Solution: Check firewall

# Windows:
# Windows Defender → Firewall → Allow app

# macOS:
# System Preferences → Security & Privacy → Firewall

# Linux:
# Check iptables or firewall-cmd
# Allow outbound traffic to rpc.testnet.arc.network
```

**5. MetaMask custom RPC configuration**
```bash
# Solution: Reset MetaMask

1. MetaMask → Settings → Networks → Arc Testnet
2. Click "X" to delete
3. Go to https://docs.arc.network
4. Click "Add to Wallet" button
5. Approve in MetaMask
```

---

## 💳 Smart Contract & Blockchain Issues

### Issue: "Contract Deployment Failed"

**Symptoms:**
- Error during `npm run deploy`
- "Transaction reverted"
- "Error: could not coerce..."
- Partial deployment

**Root Causes & Solutions:**

**1. Insufficient USDC balance**
```bash
# You need minimum 0.5 USDC for deployment gas

# Check balance:
# MetaMask → Shows balance
# Or: https://testnet.arcscan.app → paste your address

# Get more USDC:
# Visit: https://faucet.circle.com
# Claim 1 USDC (free, 1/day per address)

# Wait 24 hours for next claim
```

**2. Invalid USDC token address**
```bash
# Check in .env.local:
USDC_ADDRESS=0x5dd90dEaAd7F0a3dD6f5e26dd433a2139D17cFfD

# If wrong, update with correct address from:
# https://docs.arc.network/arc/references/contract-addresses

# Update .env.local
# Redeploy:
npx hardhat run scripts/deploy.ts --network arcTestnet
```

**3. Private key not set or invalid**
```bash
# Check .env.local:
PRIVATE_KEY=0x...

# If empty:
# 1. Export from MetaMask (see SETUP.md)
# 2. Add to .env.local
# 3. Restart deployment

# If invalid (doesn't start with 0x):
# 1. Remove leading/trailing spaces
# 2. Ensure it's 66 characters (0x + 64 hex chars)
# 3. No quotes around the key
```

**4. Solidity compilation error**
```bash
# Try cleaning and recompiling:
npx hardhat clean
npx hardhat compile

# Check version:
npx hardhat --version

# Verify pragma matches:
# contracts/ArcPay.sol should have:
# pragma solidity ^0.8.20;
```

**5. Network configuration wrong**
```bash
# Check hardhat.config.ts:

arcTestnet: {
  url: "https://rpc.testnet.arc.network",
  chainId: 5042002,
  accounts: process.env.PRIVATE_KEY ? [process.env.PRIVATE_KEY] : [],
}

# Verify values are correct
# Restart deployment
```

**Solution Steps:**
```bash
# 1. Check balance
# 2. Verify USDC address
# 3. Check .env.local has PRIVATE_KEY
# 4. Run compilation test
npx hardhat compile
# 5. Try deployment again
npx hardhat run scripts/deploy.ts --network arcTestnet
```

---

### Issue: "Transaction Reverted" / "Transaction Failed"

**Symptoms:**
- Error after confirming MetaMask
- "Reverted" in explorer
- Red error message in app
- USDC wasn't transferred

**Root Causes & Solutions:**

**1. Insufficient sender balance**
```bash
# Check MetaMask balance
# Ensure you have: amount + gas fees

# Example: To send 1 USDC
# Need: 1.0 + 0.05 = ~1.05 USDC total

# Get more USDC:
# https://faucet.circle.com
```

**2. Recipient address invalid**
```bash
# Check recipient address:
# - Not your own address (can't send to self)
# - Correct format (0x + 40 hex characters)
# - No typos
# - No contact names (use addresses)

# Example valid:
0x742d35Cc6634C0532925a3b844Bc9e7595f12345

# Example invalid:
742d35... (missing 0x)
0x742d (too short)
yourfriend@... (wrong format)
```

**3. Token not approved**
```bash
# Before first payment, must approve contract

Solution:
1. Click "Approve USDC" if button appears
2. Confirm in MetaMask
3. Wait for confirmation
4. Try payment again

Or manually approve:
npx hardhat run scripts/approve.ts --network arcTestnet
```

**4. Contract paused or error**
```bash
# Check contract on explorer:
# https://testnet.arcscan.app/address/YOUR_CONTRACT

# Look for errors in contract code
# Check if contract was deployed correctly

# Redeploy if necessary:
npx hardhat run scripts/deploy.ts --network arcTestnet
```

**5. Gas price too low**
```bash
# Arc uses USDC for gas with fixed pricing
# Usually not an issue, but check:

# In hardhat.config.ts:
arcTestnet: {
  gasPrice: 1000000000,  // 1 gwei
}

# Update if needed based on current network
```

**Debugging Steps:**
```bash
# 1. Check transaction on explorer
# https://testnet.arcscan.app/tx/YOUR_TX_HASH

# 2. Look for revert reason in explorer
# It tells you what went wrong

# 3. Check your balance
# MetaMask or explorer

# 4. Try smaller amount
# 0.01 USDC instead of 1

# 5. Check contract is deployed
# Visit: https://testnet.arcscan.app/address/YOUR_CONTRACT
```

---

### Issue: "Cannot Find Contract" / "Contract Not Deployed"

**Symptoms:**
- Error: "No code at address"
- "Contract not found on network"
- Address shows "unknown" on explorer
- "Contract ABI mismatch"

**Root Causes & Solutions:**

**1. Contract address wrong in .env.local**
```bash
# Check .env.local:
# grep "ARC_PAY" .env.local

# Should show:
NEXT_PUBLIC_ARC_PAY_ADDRESS=0xabcd...

# Verify address:
# 1. Starts with 0x
# 2. 42 characters total (0x + 40 hex)
# 3. No spaces or special characters

# If wrong, update from deployment output:
# npx hardhat run scripts/deploy.ts --network arcTestnet
```

**2. Contract not deployed yet**
```bash
# Check if deployment completed:

# Option 1: Check logs
# Last line of: DEPLOYMENT_SUMMARY.md

# Option 2: Check explorer
# Paste address: https://testnet.arcscan.app

# If "No code at address", contract not deployed
# Run deployment:
npx hardhat run scripts/deploy.ts --network arcTestnet
```

**3. Deployed to wrong network**
```bash
# Check hardhat.config.ts is correct:
# chainId: 5042002
# url: "https://rpc.testnet.arc.network"

# Check you're connecting to Arc Testnet:
# MetaMask → network dropdown → Arc Testnet

# Redeploy if needed:
npx hardhat run scripts/deploy.ts --network arcTestnet
```

**4. Frontend using wrong address**
```bash
# Check frontend/.env.local:
NEXT_PUBLIC_ARC_PAY_ADDRESS=0x...

# Should match root .env.local:
ARC_PAY_ADDRESS=0x...

# If different, update to match
# Both should be identical

# Restart frontend:
cd frontend
npm run dev
```

**5. Old/stale frontend cache**
```bash
# Clear browser cache:
# Ctrl+Shift+Delete (Windows/Linux)
# Cmd+Shift+Delete (macOS)

# Or press F12 → Network → Disable cache
# Reload page

# Or clear Next.js cache:
rm -rf frontend/.next
npm run build
```

---

### Issue: "Insufficient Balance" Error

**Symptoms:**
- "Insufficient balance for transfer"
- "Not enough USDC"
- Trying to send but getting denied

**Root Causes & Solutions:**

**1. Not enough USDC**
```bash
# Check balance:
# MetaMask shows your USDC balance
# https://testnet.arcscan.app/address/YOUR_ADDRESS

# Get more USDC:
https://faucet.circle.com
# Claim 1 USDC per day (free)

# Need: amount to send + gas fee (usually ~0.05 USDC)
```

**2. Confusing balance display**
```bash
# Some wallets show balance as ETH (not USDC)
# This is display bug - actually USDC

# Check on explorer for accurate balance:
# https://testnet.arcscan.app
# Paste your address
# Look for USDC token balance
```

**3. Transaction fee not accounted for**
```bash
# Example:
# Have: 1 USDC
# Want to send: 1 USDC
# But need: 1.05 USDC (1 + 0.05 fee)
# → Insufficient!

# Solution: Send less
# Or get more USDC from faucet
```

**4. Multiple pending transactions**
```bash
# If many pending transactions
# They "reserve" balance until completed

# Wait for pending to finish (check MetaMask)
# Or speed up/cancel stuck transaction
```

---

## 💻 Frontend & Application Issues

### Issue: "App Not Loading" / "Blank Page"

**Symptoms:**
- Browser shows blank page
- "localhost:3000" shows nothing
- Page keeps loading forever
- 404 error

**Root Causes & Solutions:**

**1. Development server not running**
```bash
# Check if server is started
# Should see: "ready - started server on 0.0.0.0:3000"

# Solution:
cd frontend
npm run dev

# If error, check Node version:
node --version  # Should be 18+
```

**2. Port 3000 already in use**
```bash
# Solution 1: Find what's using port 3000
# macOS/Linux:
lsof -i :3000

# Windows:
netstat -ano | findstr :3000

# Then kill process:
# macOS/Linux:
kill -9 <PID>

# Windows:
taskkill /PID <PID> /F

# Solution 2: Use different port
npm run dev -- -p 3001
# Visit: http://localhost:3001
```

**3. Next.js build error**
```bash
# Clear cache and rebuild:
rm -rf frontend/.next
npm cache clean --force
npm run build

# If error persists, check:
npm run dev  # Shows detailed error

# Fix error and try again
```

**4. Missing environment variables**
```bash
# Check frontend/.env.local exists:
ls frontend/.env.local

# If not:
cp .env.example frontend/.env.local

# Update with your values:
NEXT_PUBLIC_ARC_PAY_ADDRESS=0x...

# Restart server:
npm run dev
```

---

### Issue: "Wallet Connect Not Working"

**Symptoms:**
- Click button but nothing happens
- MetaMask popup doesn't appear
- "No provider found"
- Infinite loading on connect

**Root Causes & Solutions:**

**1. MetaMask not installed**
```bash
# Install from: https://metamask.io/

# Verify it's working:
# 1. Click MetaMask icon in browser
# 2. Should open popup
# 3. Enter password if needed
```

**2. MetaMask locked**
```bash
# Solution:
# 1. Click MetaMask icon
# 2. Enter password to unlock
# 3. Back to app and try connecting again
```

**3. Contract address not configured**
```bash
# Check frontend/.env.local:
grep "ARC_PAY_ADDRESS" frontend/.env.local

# Should show address, not empty:
NEXT_PUBLIC_ARC_PAY_ADDRESS=0xabcd...

# If empty, add address and restart:
npm run dev
```

**4. ABI file missing**
```bash
# Check ABI file exists:
ls frontend/lib/ArcPayABI.json

# If missing, run deployment:
npx hardhat run scripts/deploy.ts --network arcTestnet

# Or copy from artifacts:
cp artifacts/contracts/ArcPay.sol/ArcPay.json \
   frontend/lib/ArcPayABI.json
```

**5. Browser extension blocking**
```bash
# Solution:
# 1. Check for shield icon in address bar
# 2. Click shield → allow this site
# 3. Reload page
# 4. Try connecting again
```

---

### Issue: "QR Code Not Generating" / "QR Scanner Not Working"

**Symptoms:**
- QR code button does nothing
- QR display blank or broken
- Camera permission denied
- Scanner not detecting codes

**Root Causes & Solutions:**

**1. Camera permission denied**
```bash
# Solution:
# Browser → Settings → Site Permissions → Camera
# Allow camera access for localhost:3000

# Or:
# Address bar → Camera icon → Allow
```

**2. Camera not available**
```bash
# Check if device has camera:
# - Laptop/desktop: Built-in or USB camera
# - Mobile: Should have camera

# Verify camera works:
# Settings → Camera → Test camera
```

**3. QR code library not installed**
```bash
# Install required packages:
cd frontend
npm install qrcode.react jsqr

# Restart:
npm run dev
```

**4. HTTPS required for camera**
```bash
# Camera access requires HTTPS in production
# Development (localhost) should work over HTTP

# For production:
# Ensure your site uses HTTPS
```

**5. QR data encoding wrong**
```bash
# Check payment data being encoded:
# Should be: arcpay:recipient:amount

# Verify in browser console (F12):
# Look for encoding messages
# Check QR data being generated
```

**Debugging QR Issues:**
```bash
# 1. Open browser console (F12)
# 2. Try generating QR
# 3. Look for errors
# 4. Check: qrcode.react installed
# 5. Check: jsQR installed
# 6. Restart: npm run dev
```

---

### Issue: "Transaction History Empty"

**Symptoms:**
- No transactions showing
- Page loads but no list
- "No transactions" message incorrect
- History from before not appearing

**Root Causes & Solutions:**

**1. No transactions created yet**
```bash
# Solution: Send a test payment
# 1. Go to Send page
# 2. Send USDC to another address
# 3. Confirm transaction
# 4. Wait for confirmation
# 5. Go back to History page
# 6. Should appear

# Might take 10-30 seconds to confirm
```

**2. Contract events not emitting**
```bash
# Check contract deployment was successful:
# 1. Visit explorer: https://testnet.arcscan.app
# 2. Paste contract address
# 3. Verify "Code" section is not empty
# 4. If empty, contract not deployed correctly
# 5. Redeploy: npx hardhat run scripts/deploy.ts
```

**3. Event listener not connected**
```bash
# Check browser console for errors (F12):
# Look for "Error listening to events"
# Look for contract connection issues

# Solution:
# 1. Check NEXT_PUBLIC_RPC_URL in env
# 2. Check NEXT_PUBLIC_ARC_PAY_ADDRESS in env
# 3. Restart frontend:
cd frontend
npm run dev
```

**4. Wrong address being queried**
```bash
# Transaction history is per-address
# Make sure you're looking at correct account

# Check MetaMask:
# Which address is active?
# History only shows transactions for that address

# Sent transactions: Show in your history
# Received transactions: Show in recipient's history
```

**5. localStorage cleared**
```bash
# Browser may have cleared cache
# Solution: Send new test transaction

# Or check browser console:
# F12 → Console → paste:
# localStorage.getItem('transactions')
# Should show transaction data
```

---

## 📦 Installation & Setup Issues

### Issue: "npm install Failed" / "Dependency Error"

**Symptoms:**
- `npm install` hangs or errors
- "peer dependency" warnings
- "Module not found" after install
- Partial installation

**Root Causes & Solutions:**

**1. npm cache corrupted**
```bash
# Clear npm cache:
npm cache clean --force

# Try installing again:
npm install
```

**2. Node/npm version incompatible**
```bash
# Check version:
node --version   # Should be 18+
npm --version    # Should be 9+

# Upgrade if needed:
# https://nodejs.org/  (recommended)

# Or use nvm (version manager):
nvm install 18
nvm use 18
```

**3. Network connection issue during install**
```bash
# Network interrupted during package download
# Solution:
npm cache clean --force
npm install

# Or increase timeout:
npm install --fetch-timeout=120000
```

**4. Disk space full**
```bash
# Check available space:
# Windows: Properties on drive
# macOS: Apple menu → About This Mac
# Linux: df -h

# Need at least 2GB free
# Delete old files if needed
```

**5. Permissions error**
```bash
# macOS/Linux permission denied:
sudo chown -R $(whoami) ~/.npm

# Then try again:
npm install

# Or use sudo:
sudo npm install
```

---

### Issue: "Module Not Found" / "Cannot find module"

**Symptoms:**
- "Cannot find module 'ethers'"
- "Module not found: 'next'"
- Error during build or dev
- Some files missing

**Root Causes & Solutions:**

**1. Dependencies not installed**
```bash
# Install in root:
npm install

# Install in frontend:
cd frontend && npm install && cd ..

# Verify:
ls node_modules | head
# Should show folders
```

**2. Wrong directory**
```bash
# Make sure you're in correct directory:
pwd  # Should end with "arcpay" or "frontend"

# If in wrong place:
cd ~/arcpay
cd frontend  # if doing frontend work
```

**3. Partial install**
```bash
# Delete and reinstall:
rm -rf node_modules package-lock.json
npm cache clean --force
npm install

# For frontend:
cd frontend
rm -rf node_modules package-lock.json
npm install
cd ..
```

**4. TypeScript path issue**
```bash
# Check tsconfig.json exists:
ls tsconfig.json

# If missing, create:
npx tsc --init

# Update for your setup:
cat > tsconfig.json << 'EOF'
{
  "compilerOptions": {
    "target": "ES2020",
    "module": "ESNext",
    "moduleResolution": "bundler"
  }
}
EOF
```

---

### Issue: "Compilation Error" / "Build Fails"

**Symptoms:**
- `npm run build` shows errors
- TypeScript errors
- Unexpected token errors
- Syntax errors shown

**Root Causes & Solutions:**

**1. TypeScript compilation error**
```bash
# Check errors:
npm run build

# Error message shows location
# Fix the file (usually type mismatch)

# Example:
# error TS2345: Argument of type 'string' is 
# not assignable to parameter of type 'number'

# Solution: Ensure correct type
```

**2. Missing import**
```bash
# Error: "Module not found"
# Solution: Add missing import

# Example error:
# Cannot find module './ArcPayABI'

# Fix:
# 1. Check file exists: ls frontend/lib/ArcPayABI.json
# 2. Check path is correct
# 3. Add if missing (from deployment)
```

**3. ESLint/Prettier errors**
```bash
# Some errors are style issues, not runtime
# Solution:
# Run formatter:
npx prettier --write .

# Or fix manually based on error messages
```

**4. Outdated dependencies**
```bash
# Update all dependencies:
npm update

# Update frontend:
cd frontend && npm update && cd ..

# Then rebuild:
npm run build
```

---

## 📱 Mobile & iPad Issues

### Issue: "Camera Not Working on Mobile"

**Symptoms:**
- Mobile app can't access camera
- QR scanner button doesn't work
- "Permission denied" error
- Safari specific issue

**Root Causes & Solutions:**

**1. Camera permission not granted**
```bash
# Solution:
# 1. Safari/Chrome Settings → Apps → Camera
# 2. Enable camera for your domain
# 3. Reload page
# 4. Try scanning again
```

**2. HTTPS required on mobile**
```bash
# Mobile browsers require HTTPS for camera
# Development: localhost works without HTTPS
# Production: Must use HTTPS

# For testing on mobile:
# 1. Deploy to HTTPS (Vercel recommended)
# 2. Or use ngrok tunnel:
ngrok http 3000
# 3. Visit ngrok URL on mobile
```

**3. Browser doesn't support camera API**
```bash
# Check browser compatibility:
# Safari, Chrome, Firefox: All support
# Internet Explorer: Does NOT support

# Solution:
# Use modern browser
# Try Chrome or Firefox on mobile
```

---

### Issue: "Touch Not Responsive" / "UI Broken on iPad"

**Symptoms:**
- Buttons not responding to touch
- Text input unresponsive
- Layout looks wrong on iPad
- Landscape mode broken

**Root Causes & Solutions:**

**1. Viewport not configured**
```bash
# Check in frontend/app/layout.tsx:

export const metadata = {
  viewport: "width=device-width, initial-scale=1"
}

# If missing, add to layout.tsx
```

**2. CSS media queries not working**
```bash
# Check Tailwind CSS configuration:
# tailwind.config.ts

# Should have:
screens: {
  sm: '640px',
  md: '768px',
  lg: '1024px',
  xl: '1280px',
  '2xl': '1536px',
}

# If missing, update configuration
```

**3. Touch event not handled**
```bash
# JavaScript code might not handle touch events
# Solution: Use onTouchEnd and onClick:

<button
  onClick={handleClick}
  onTouchEnd={handleClick}
  className="..."
>
  Click me
</button>
```

**4. Font too small on iPad**
```bash
# Check text size:
# Should be minimum 16px for mobile

# In Tailwind:
<p className="text-base md:text-lg">
```

**5. Button hit area too small**
```bash
# Mobile buttons need 48x48px minimum
# Check your Tailwind classes:

<button className="px-4 py-3 md:px-6 md:py-4">
  {/* At least 48x48 on mobile */}
</button>
```

---

## 🔍 Advanced Debugging

### Enable Debug Logging

```bash
# Set debug mode in .env.local:
NEXT_PUBLIC_DEBUG=true

# This shows detailed console logs
# Check browser console (F12 → Console)
```

### Check Contract State

```bash
# Read contract directly:
npx hardhat run scripts/check-contract.ts --network arcTestnet

# This shows:
# - Deployed address
# - Owner
# - Total transactions
# - Fee settings
```

### Inspect Transaction Details

```bash
# On testnet.arcscan.app:
# 1. Paste transaction hash
# 2. Look at "Transaction Details"
# 3. Check "Logs" for events
# 4. Check "Input" for encoded data
# 5. Look for "Revert Reason" if failed
```

### Check Event Logs

```javascript
// In browser console (F12):
// Get latest block:
await ethers.provider.getBlockNumber()

// Get events from block:
const filter = contract.filters.PaymentSent()
const logs = await contract.queryFilter(
  filter,
  blockNumber - 100,  // Last 100 blocks
  blockNumber
)
console.log(logs)
```

---

## 🚀 Getting Help

If you can't find the answer:

1. **Check Full Documentation:**
   - ARCHITECTURE.md - System design
   - SETUP.md - Setup guide
   - API.md - Contract API

2. **Search Issues:**
   - GitHub Issues in repository
   - Stack Overflow [web3] tag
   - Arc Discord community

3. **Ask on Discord:**
   - https://discord.com/invite/buildonarc
   - #developers channel
   - Include error message and steps to reproduce

4. **Check Status:**
   - Network status: https://status.arc.network
   - Faucet status: https://faucet.circle.com
   - Explorer: https://testnet.arcscan.app

---

## 📋 Error Message Reference

| Error | Likely Cause | Solution |
|-------|--------------|----------|
| "Cannot find contract" | Wrong address or not deployed | Check .env, redeploy |
| "Insufficient balance" | Not enough USDC | Get from faucet |
| "Network mismatch" | On wrong network | Switch to Arc Testnet |
| "Contract not found" | Contract deployed elsewhere | Check chain, redeploy |
| "Transaction reverted" | Invalid input or permission | Check balance, approvals |
| "No code at address" | Contract not deployed | Run deployment |
| "Invalid RPC URL" | Bad RPC endpoint | Use official RPC |
| "Please install MetaMask" | Extension not installed | Install from metamask.io |
| "Module not found" | Dependencies missing | npm install |
| "Cannot connect to RPC" | Network issue | Check internet, use alt RPC |

---

## ✅ Verification Checklist

Before contacting support, verify:

- [ ] Node version is 18+: `node --version`
- [ ] MetaMask is installed and unlocked
- [ ] On Arc Testnet (Chain ID 5042002)
- [ ] Have at least 0.5 USDC for tests
- [ ] Contract deployed successfully
- [ ] Contract address in .env.local
- [ ] Frontend can read contract ABI
- [ ] .env.local file not committed to git
- [ ] npm install completed without errors
- [ ] No portsconflicts (3000, 8545)

---

**Happy Troubleshooting! 🔧**

If you resolve an issue not listed here, consider contributing it back to help others!

Version: 1.0  
Last Updated: May 2026
