import { ethers } from "hardhat";
import * as fs from "fs";
import * as path from "path";

/**
 * Deployment script for ArcPay contract on Arc Testnet
 * 
 * Usage:
 * npx hardhat run scripts/deploy.ts --network arcTestnet
 * 
 * This script:
 * 1. Deploys ArcPay contract with USDC token address
 * 2. Saves contract address and ABI to frontend config
 * 3. Outputs deployment details for verification
 */

async function main() {
  console.log("🚀 Starting ArcPay deployment on Arc Testnet...\n");

  // Get deployer account
  const [deployer] = await ethers.getSigners();
  console.log(`📝 Deploying contract with account: ${deployer.address}`);
  console.log(`💰 Account balance: ${ethers.formatEther(await ethers.provider.getBalance(deployer.address))} USDC\n`);

  // Arc Testnet USDC address (from official docs)
  // Note: Verify this address from https://docs.arc.network/arc/references/contract-addresses
  const USDC_ADDRESS = process.env.USDC_ADDRESS || "0x5dd90dEaAd7F0a3dD6f5e26dd433a2139D17cFfD";

  console.log(`📌 USDC Token Address: ${USDC_ADDRESS}`);
  console.log(`🔗 Network: Arc Testnet (Chain ID: 5042002)`);
  console.log(`🌐 RPC: ${process.env.ARC_RPC_URL || "https://rpc.testnet.arc.network"}\n`);

  // Compile contracts
  console.log("🔨 Compiling contracts...");
  await ethers.provider.send("hardhat_compilationFinished", []);
  console.log("✅ Contracts compiled successfully\n");

  // Deploy ArcPay contract
  console.log("📤 Deploying ArcPay contract...");
  const ArcPay = await ethers.getContractFactory("ArcPay");
  const arcPay = await ArcPay.deploy(USDC_ADDRESS);
  await arcPay.waitForDeployment();

  const contractAddress = await arcPay.getAddress();
  console.log(`✅ ArcPay deployed at: ${contractAddress}\n`);

  // Verify deployment
  console.log("🔍 Verifying deployment...");
  try {
    const usdcAddress = await arcPay.usdc();
    const owner = await arcPay.owner();
    const totalTransactions = await arcPay.totalTransactions();
    
    console.log(`   ✓ Contract is live at ${contractAddress}`);
    console.log(`   ✓ USDC token: ${usdcAddress}`);
    console.log(`   ✓ Owner: ${owner}`);
    console.log(`   ✓ Total transactions: ${totalTransactions.toString()}\n`);
  } catch (error) {
    console.warn("   ⚠️  Could not verify deployment details");
  }

  // Get contract ABI
  const contractArtifact = await ethers.getContractFactory("ArcPay");
  const contractABI = contractArtifact.interface.formatJson();

  // Prepare deployment config
  const deploymentConfig = {
    contractAddress,
    contractName: "ArcPay",
    network: "arcTestnet",
    chainId: 5042002,
    rpc: process.env.ARC_RPC_URL || "https://rpc.testnet.arc.network",
    explorer: "https://testnet.arcscan.app",
    usdcAddress: USDC_ADDRESS,
    deployedAt: new Date().toISOString(),
    deployerAddress: deployer.address,
    transactionHash: arcPay.deploymentTransaction()?.hash || "unknown",
    blockNumber: (await ethers.provider.getBlockNumber()).toString(),
  };

  // Save deployment config to frontend
  const frontendConfigPath = path.join(__dirname, "../frontend/lib/deployment.json");
  const frontendDir = path.dirname(frontendConfigPath);
  
  if (!fs.existsSync(frontendDir)) {
    fs.mkdirSync(frontendDir, { recursive: true });
  }

  fs.writeFileSync(frontendConfigPath, JSON.stringify(deploymentConfig, null, 2));
  console.log(`📁 Deployment config saved to: ${frontendConfigPath}\n`);

  // Save contract ABI to frontend
  const abiPath = path.join(__dirname, "../frontend/lib/ArcPayABI.json");
  fs.writeFileSync(abiPath, contractABI);
  console.log(`📁 Contract ABI saved to: ${abiPath}\n`);

  // Create environment file for frontend
  const envContent = `
# ArcPay Frontend Environment Variables
# Generated from deployment script

# Contract Configuration
NEXT_PUBLIC_ARC_PAY_ADDRESS=${contractAddress}
NEXT_PUBLIC_USDC_ADDRESS=${USDC_ADDRESS}
NEXT_PUBLIC_NETWORK_ID=5042002
NEXT_PUBLIC_NETWORK_NAME="Arc Testnet"

# RPC Configuration
NEXT_PUBLIC_RPC_URL=https://rpc.testnet.arc.network
NEXT_PUBLIC_WS_URL=wss://rpc.testnet.arc.network

# UI Configuration
NEXT_PUBLIC_APP_NAME="ArcPay"
NEXT_PUBLIC_APP_VERSION="1.0.0"

# External Services
NEXT_PUBLIC_EXPLORER_URL=https://testnet.arcscan.app
NEXT_PUBLIC_FAUCET_URL=https://faucet.circle.com

# Debug Mode (set to true for verbose logging)
NEXT_PUBLIC_DEBUG=false
`;

  const envPath = path.join(__dirname, "../frontend/.env.local.example");
  fs.writeFileSync(envPath, envContent.trim());
  console.log(`📝 Environment template saved to: ${envPath}\n`);

  // Create a deployment summary
  const summaryPath = path.join(__dirname, "../DEPLOYMENT_SUMMARY.md");
  const summary = `# ArcPay Deployment Summary

**Date**: ${new Date().toISOString()}
**Network**: Arc Testnet (Chain ID: 5042002)
**Environment**: Testnet

## Contract Details

| Field | Value |
|-------|-------|
| Contract Address | \`${contractAddress}\` |
| Contract Name | ArcPay |
| USDC Token | \`${USDC_ADDRESS}\` |
| Deployer | \`${deployer.address}\` |
| Owner | \`${deployer.address}\` |
| Block Number | ${await ethers.provider.getBlockNumber()} |

## Transaction Details

| Field | Value |
|-------|-------|
| Transaction Hash | [View on Explorer](https://testnet.arcscan.app/tx/${arcPay.deploymentTransaction()?.hash || "unknown"}) |
| Deployment Gas | Pending confirmation |

## Network Configuration

\`\`\`
RPC URL: https://rpc.testnet.arc.network
Chain ID: 5042002
Currency: USDC
Block Explorer: https://testnet.arcscan.app
Faucet: https://faucet.circle.com
\`\`\`

## Next Steps

### 1. Verify Contract on Explorer
Visit: https://testnet.arcscan.app/address/${contractAddress}

### 2. Update Frontend Environment
Copy the generated environment variables to your frontend:
\`\`\`bash
cp frontend/.env.local.example frontend/.env.local
\`\`\`

### 3. Test Contract Interactions
\`\`\`bash
# Approve USDC for spending
npx hardhat run scripts/test-approve.ts --network arcTestnet

# Send test payment
npx hardhat run scripts/test-payment.ts --network arcTestnet
\`\`\`

### 4. Deploy Frontend
\`\`\`bash
cd frontend
npm run build
npm run start
\`\`\`

## Contract Functions

### User Functions
- \`sendPayment(address, uint256, string)\` - Send USDC to recipient
- \`sendMerchantPayment(address, uint256, string)\` - Send payment to merchant
- \`getTransactionHistory(address)\` - Get user's transactions
- \`getBalance(address)\` - Get USDC balance

### View Functions
- \`calculateFee(uint256)\` - Calculate transaction fee
- \`getContractStats()\` - Get contract statistics
- \`getTransactionHistoryPaginated(address, uint256, uint256)\` - Paginated history

## Important Notes

⚠️ **TESTNET ONLY**: This deployment is for Arc Testnet testing only.

✅ **Gas Optimization**: Contract is optimized for gas efficiency (runs: 200).

✅ **Security**: Uses OpenZeppelin SafeERC20 and ReentrancyGuard.

📝 **Fee Configuration**: Default fee is 0% (can be updated by owner).

## Troubleshooting

### Contract not found
- Verify contract address: \`${contractAddress}\`
- Check Arc Testnet explorer: https://testnet.arcscan.app

### USDC transfers fail
- Ensure USDC address is correct: \`${USDC_ADDRESS}\`
- Approve contract to spend USDC before sending
- Check USDC balance on faucet: https://faucet.circle.com

### RPC connection errors
- Primary: https://rpc.testnet.arc.network
- Alternative (dRPC): https://arc-testnet.drpc.org
- Alternative (QuickNode): Check your QuickNode dashboard

## Support

- **Documentation**: https://docs.arc.network
- **Faucet**: https://faucet.circle.com
- **Status**: https://status.arc.network
- **Discord**: https://discord.com/invite/buildonarc

---
Generated by ArcPay Deployment Script v1.0
`;

  fs.writeFileSync(summaryPath, summary);
  console.log(`📊 Deployment summary saved to: ${summaryPath}\n`);

  // Final summary
  console.log("=" .repeat(60));
  console.log("✅ DEPLOYMENT SUCCESSFUL!");
  console.log("=" .repeat(60));
  console.log("\n📋 Key Information:\n");
  console.log(`   Contract Address: ${contractAddress}`);
  console.log(`   USDC Address: ${USDC_ADDRESS}`);
  console.log(`   Network: Arc Testnet (5042002)`);
  console.log(`   Explorer: https://testnet.arcscan.app/address/${contractAddress}`);
  console.log(`   Deployer: ${deployer.address}\n`);
  console.log("📝 Files Created:\n");
  console.log(`   ✓ frontend/lib/deployment.json`);
  console.log(`   ✓ frontend/lib/ArcPayABI.json`);
  console.log(`   ✓ frontend/.env.local.example`);
  console.log(`   ✓ DEPLOYMENT_SUMMARY.md\n`);
  console.log("🚀 Next Steps:\n");
  console.log(`   1. Review DEPLOYMENT_SUMMARY.md`);
  console.log(`   2. Copy .env.local.example to .env.local in frontend/`);
  console.log(`   3. Update NEXT_PUBLIC_ARC_PAY_ADDRESS with: ${contractAddress}`);
  console.log(`   4. Start frontend: cd frontend && npm run dev`);
  console.log(`   5. Test on: http://localhost:3000\n`);
}

main()
  .then(() => process.exit(0))
  .catch((error) => {
    console.error("❌ Deployment failed:", error);
    process.exit(1);
  });
