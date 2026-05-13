# 🚀 ArcPay Deployment Guide

Complete guide for deploying ArcPay smart contract and frontend to production.

---

## 📋 Deployment Checklist

Before deploying, ensure:

- [ ] All code is tested and reviewed
- [ ] No sensitive data in git repository
- [ ] .env.local is in .gitignore
- [ ] Contract is audited (optional but recommended)
- [ ] Frontend builds without errors
- [ ] All tests pass
- [ ] Documentation is updated
- [ ] Backup of deployment keys created
- [ ] Team aware of deployment

---

## 🔐 Phase 1: Pre-Deployment Security

### Step 1.1: Audit .gitignore

```bash
# Verify sensitive files are ignored:
cat .gitignore

# Should contain:
.env.local
.env
.env.production
node_modules/
.next/
artifacts/
typechain-types/
```

### Step 1.2: Verify No Secrets in Code

```bash
# Search for accidentally committed secrets:
git log --all -p | grep -i "private_key\|api_key\|secret"

# Should return nothing (no matches)

# If found, follow: https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/removing-sensitive-data-from-a-repository
```

### Step 1.3: Create Secure Backup

```bash
# Backup your private key in secure location:
# 1. Use secure password manager (1Password, LastPass, etc.)
# 2. Write down seed phrase (if using new account)
# 3. Store in safe place (not computer)
# 4. Never share with anyone

# Generate new deployment account (recommended):
# Create new MetaMask account
# Export private key
# Fund with USDC from testnet
# Use for deployment only
```

---

## 🧪 Phase 2: Testing Before Deployment

### Step 2.1: Run All Tests

```bash
# Compile contracts
npx hardhat compile

# Run contract tests
npx hardhat test

# Check test output:
# Should show: X passing (X.XXXs)

# Check gas usage:
REPORT_GAS=true npx hardhat test
```

### Step 2.2: Test on Testnet

```bash
# Deploy to testnet:
npx hardhat run scripts/deploy.ts --network arcTestnet

# Note the contract address from output

# Test contract:
npx hardhat run scripts/test-payment.ts --network arcTestnet

# Verify on explorer:
# https://testnet.arcscan.app/address/CONTRACT_ADDRESS
```

### Step 2.3: Test Frontend

```bash
# Navigate to frontend
cd frontend

# Build production bundle
npm run build

# Check for errors
# Should complete with: "✓ Exported to .next"

# Test production build locally
npm run start

# Visit: http://localhost:3000
# Test: Wallet connection, payment sending, history

# Return to root
cd ..
```

### Step 2.4: Smoke Tests

Perform these manual tests:

- [ ] Connect wallet - button works
- [ ] Display balance - shows correct amount
- [ ] Send 0.1 USDC - transaction succeeds
- [ ] View history - transaction appears
- [ ] Scan QR code - decodes correctly
- [ ] Mobile layout - responsive on 375px width
- [ ] iPad landscape - proper orientation
- [ ] Error handling - invalid address rejected

---

## 📦 Phase 3: Deploy Smart Contract

### Step 3.1: Prepare for Arc Mainnet (Future)

When Arc mainnet launches, use official USDC address:

```bash
# Update hardhat.config.ts with mainnet network:

arcMainnet: {
  url: "https://rpc.arc.network",  // When available
  chainId: 42161,  // Check official chainId
  accounts: process.env.PRIVATE_KEY ? [process.env.PRIVATE_KEY] : [],
}
```

### Step 3.2: Deploy to Arc Testnet (Current)

```bash
# Verify private key is set
grep PRIVATE_KEY .env.local

# Deploy:
npx hardhat run scripts/deploy.ts --network arcTestnet

# Output includes:
# ✅ ArcPay deployed at: 0x...
# 📁 Files created:
#    - DEPLOYMENT_SUMMARY.md
#    - frontend/lib/deployment.json
#    - frontend/lib/ArcPayABI.json
#    - frontend/.env.local.example

# Save this information securely!
```

### Step 3.3: Verify Deployment

```bash
# Check contract on explorer:
# Visit: https://testnet.arcscan.app/address/0x...

# Verify:
# - Code is present (not blank)
# - Correct version deployed
# - Owner address matches

# Test contract interaction:
npx hardhat run scripts/check-contract.ts --network arcTestnet
```

### Step 3.4: Publish Deployment Summary

```bash
# Create deployment record:

Date: 2026-05-12
Network: Arc Testnet
Contract: ArcPay
Address: 0x...
USDC: 0x5dd90dEaAd7F0a3dD6f5e26dd433a2139D17cFfD
Deployer: 0x...
Transaction: https://testnet.arcscan.app/tx/...
Block: XXXXX

# Save to README or wiki
```

---

## 🌐 Phase 4: Deploy Frontend

### Option A: Deploy to Vercel (Recommended)

Vercel is optimized for Next.js and simplifies deployment.

#### Step 4A.1: Prepare Repository

```bash
# Ensure all code is committed:
git status  # Should be clean

# Push to GitHub:
git push origin main
```

#### Step 4A.2: Create Vercel Account

1. Visit: https://vercel.com
2. Sign up (free tier available)
3. Verify email address
4. Create team (optional)

#### Step 4A.3: Import Project

1. Click "Add New..." → "Project"
2. Select GitHub provider
3. Connect GitHub account
4. Select your arcpay repository
5. Click "Import"

#### Step 4A.4: Configure Environment

1. Under "Environment Variables", add:
   ```
   NEXT_PUBLIC_RPC_URL=https://rpc.testnet.arc.network
   NEXT_PUBLIC_CHAIN_ID=5042002
   NEXT_PUBLIC_NETWORK_NAME=Arc Testnet
   NEXT_PUBLIC_USDC_ADDRESS=0x5dd90dEaAd7F0a3dD6f5e26dd433a2139D17cFfD
   NEXT_PUBLIC_ARC_PAY_ADDRESS=0x...  (your contract address)
   NEXT_PUBLIC_EXPLORER_URL=https://testnet.arcscan.app
   NEXT_PUBLIC_FAUCET_URL=https://faucet.circle.com
   ```

2. Click "Deploy"

#### Step 4A.5: Verify Deployment

```bash
# Vercel shows:
# ✓ Building... (2-3 minutes)
# ✓ Deployment complete
# Your production URL: https://arcpay-XXXXX.vercel.app

# Visit URL and test:
# - Page loads
# - Connects to MetaMask
# - Shows balance
# - Can send payment
```

#### Step 4A.6: Set Up Auto-Deploy

1. GitHub → Settings → Branches
2. Set main as default branch
3. Vercel automatically deploys on push
4. Future pushes auto-deploy to production

**Vercel Benefits:**
- ✅ Free tier with generous limits
- ✅ Automatic HTTPS
- ✅ Global CDN
- ✅ Easy rollbacks
- ✅ Production monitoring
- ✅ Automatic deployments

---

### Option B: Self-Hosted Deployment

For hosting on your own server:

#### Step 4B.1: Build Production Bundle

```bash
# Navigate to frontend
cd frontend

# Build optimized bundle
npm run build

# Output creates:
# .next/          - Next.js app
# public/         - Static files
# package.json    - Dependencies

# Return to root
cd ..
```

#### Step 4B.2: Prepare Server

**Requirements:**
- Node.js 18+ installed
- 500MB free disk space
- npm or yarn installed
- Port 3000 available (or alternate)

**Server Setup:**
```bash
# SSH into server
ssh user@yourdomain.com

# Install Node.js
curl https://nodejs.org/dist/v18.0.0/node-v18.0.0-linux-x64.tar.xz | tar xJ
export PATH=$(pwd)/node-v18.0.0-linux-x64/bin:$PATH

# Verify
node --version  # v18.0.0
npm --version   # 9+
```

#### Step 4B.3: Deploy Application

```bash
# Create deployment directory
mkdir /opt/arcpay
cd /opt/arcpay

# Clone repository
git clone https://github.com/yourusername/arcpay.git .
cd frontend

# Install dependencies
npm install --production

# Build
npm run build

# Create .env.local with production values
cat > .env.local << 'EOF'
NEXT_PUBLIC_RPC_URL=https://rpc.testnet.arc.network
NEXT_PUBLIC_ARC_PAY_ADDRESS=0x...
# ... other variables
EOF
```

#### Step 4B.4: Run Application

**Option 1: PM2 (Recommended)**

```bash
# Install PM2
npm install -g pm2

# Start app
pm2 start npm --name "arcpay" -- start

# Auto-start on reboot
pm2 startup
pm2 save

# Monitor
pm2 logs arcpay
pm2 status
```

**Option 2: Systemd**

```bash
# Create service file
sudo nano /etc/systemd/system/arcpay.service

# Add content:
[Unit]
Description=ArcPay Frontend
After=network.target

[Service]
Type=simple
User=www-data
WorkingDirectory=/opt/arcpay/frontend
ExecStart=/usr/bin/npm start
Restart=always

[Install]
WantedBy=multi-user.target

# Enable and start:
sudo systemctl enable arcpay
sudo systemctl start arcpay
sudo systemctl status arcpay
```

#### Step 4B.5: Set Up Reverse Proxy (Nginx)

```bash
# Install Nginx
sudo apt install nginx

# Create config
sudo nano /etc/nginx/sites-available/arcpay

# Add:
server {
    listen 80;
    server_name yourdomain.com www.yourdomain.com;

    location / {
        proxy_pass http://localhost:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_cache_bypass $http_upgrade;
    }
}

# Enable
sudo ln -s /etc/nginx/sites-available/arcpay /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl restart nginx
```

#### Step 4B.6: Set Up HTTPS (Let's Encrypt)

```bash
# Install Certbot
sudo apt install certbot python3-certbot-nginx

# Get certificate
sudo certbot --nginx -d yourdomain.com -d www.yourdomain.com

# Auto-renew
sudo systemctl enable certbot.timer
```

#### Step 4B.7: Monitor Deployment

```bash
# Check application logs
pm2 logs arcpay

# Check Nginx logs
sudo tail -f /var/log/nginx/access.log
sudo tail -f /var/log/nginx/error.log

# Monitor system resources
top
df -h
```

---

## 📝 Phase 5: Post-Deployment

### Step 5.1: Test Live Application

```bash
# 1. Visit deployed URL in browser
# 2. Connect MetaMask wallet
# 3. Check balance displays correctly
# 4. Send test payment
# 5. Verify transaction on explorer
# 6. Check transaction appears in history
# 7. Test QR code generation
# 8. Test mobile responsiveness
# 9. Check error handling
```

### Step 5.2: Monitor Performance

**Vercel:**
```
Vercel Dashboard → Settings → Monitoring
- View page load metrics
- Track errors
- Monitor API usage
```

**Self-hosted:**
```bash
# Monitor application
pm2 logs arcpay --lines 100

# Check system resources
free -h           # Memory
df -h             # Disk
top -b -n 1       # CPU

# Check web server
sudo systemctl status nginx
curl -I https://yourdomain.com
```

### Step 5.3: Set Up Monitoring & Alerts

**Optional but recommended:**

- Set up error tracking (Sentry, LogRocket)
- Set up uptime monitoring (UptimeRobot)
- Set up performance monitoring (New Relic)
- Set up alerts for critical errors

```javascript
// Example: Sentry integration

import * as Sentry from "@sentry/nextjs";

Sentry.init({
  dsn: "YOUR_SENTRY_DSN",
  environment: "production",
  tracesSampleRate: 1.0,
});
```

### Step 5.4: Create Runbook

Document your deployment:

```markdown
# ArcPay Runbook

## Deployment Details
- URL: https://arcpay.yourdomain.com
- Contract: 0x...
- Deployed: 2026-05-12

## Accessing Logs
- Vercel: Dashboard → Logs
- Self-hosted: pm2 logs arcpay

## Rolling Back
- Vercel: Auto-rollback from dashboard
- Self-hosted: git revert && npm run build && restart

## Emergency Contacts
- Team Lead: ...
- DevOps: ...
```

---

## 🔄 Phase 6: Continuous Integration & Deployment (Optional)

### Set Up GitHub Actions

Create `.github/workflows/deploy.yml`:

```yaml
name: Deploy to Vercel

on:
  push:
    branches: [main]

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      
      - uses: actions/setup-node@v3
        with:
          node-version: '18'
      
      - run: npm install
      - run: npm run test
      - run: npm run build
      
      - uses: vercel/action@main
        with:
          vercel-token: ${{ secrets.VERCEL_TOKEN }}
          vercel-org-id: ${{ secrets.VERCEL_ORG_ID }}
          vercel-project-id: ${{ secrets.VERCEL_PROJECT_ID }}
```

### Setup Secrets in GitHub

1. GitHub → Settings → Secrets
2. Add: VERCEL_TOKEN, VERCEL_ORG_ID, VERCEL_PROJECT_ID
3. Commits to main auto-deploy

---

## 📊 Phase 7: Analytics & Monitoring

### Set Up Web Analytics

```javascript
// pages/_app.tsx
import { useEffect } from 'react';
import { useRouter } from 'next/router';

export default function App({ Component, pageProps }) {
  const router = useRouter();

  useEffect(() => {
    const handleRouteChange = (url) => {
      // Your analytics here
      console.log(`Page changed to ${url}`);
    };

    router.events.on('routeChangeComplete', handleRouteChange);
    return () => router.events.off('routeChangeComplete', handleRouteChange);
  }, [router.events]);

  return <Component {...pageProps} />;
}
```

### Track Important Events

```javascript
// lib/analytics.ts
export const trackEvent = (name: string, data?: any) => {
  // Send to analytics service
  console.log(`Event: ${name}`, data);
};

// Usage:
trackEvent('payment_sent', { amount: '1.0', recipient: '0x...' });
trackEvent('wallet_connected', { address: '0x...' });
```

---

## 🔐 Phase 8: Security Hardening

### Step 8.1: Update Security Headers

For self-hosted, add to Nginx config:

```nginx
add_header X-Content-Type-Options "nosniff" always;
add_header X-Frame-Options "SAMEORIGIN" always;
add_header X-XSS-Protection "1; mode=block" always;
add_header Referrer-Policy "strict-origin-when-cross-origin" always;
add_header Permissions-Policy "geolocation=(), microphone=(), camera=()" always;
```

### Step 8.2: Set Up WAF (Web Application Firewall)

For Vercel: Built-in (no action needed)

For self-hosted:
- Use ModSecurity with Nginx
- Or use Cloudflare (free tier available)

### Step 8.3: Backup Strategy

```bash
# Backup contract ABI
cp frontend/lib/ArcPayABI.json backups/abi-$(date +%Y%m%d).json

# Backup environment config
cp .env.local backups/env-$(date +%Y%m%d)

# Backup database (if applicable)
# mysqldump -u user -p db > backups/db-$(date +%Y%m%d).sql
```

---

## 📚 Phase 9: Documentation

### Update Documentation

- [ ] README - Add deployment link
- [ ] DEPLOYMENT.md - Update with actual URLs
- [ ] API.md - Add API documentation
- [ ] Create RUNBOOK.md - Operational guide

### Create Deployment Notes

```markdown
# Deployment Notes - 2026-05-12

## Changes
- Version 1.0.0 released
- Contract deployed to Arc Testnet
- Frontend deployed to Vercel

## Deployment Times
- Contract: 5 minutes (deploy + verification)
- Frontend: 3 minutes (build + push)
- Total: 8 minutes

## Issues
- None noted

## Next Steps
- Monitor for errors
- Collect user feedback
- Plan v1.1 enhancements
```

---

## ⚠️ Rollback Procedure

If something goes wrong:

### Vercel Rollback

```
Vercel Dashboard → Deployments → Select previous version → Redeploy
```

Takes 2-3 minutes.

### Self-Hosted Rollback

```bash
# Revert code
git revert HEAD

# Rebuild
npm run build

# Restart
pm2 restart arcpay
```

### Smart Contract Rollback

⚠️ **Smart contracts cannot be rolled back!**

Options:
1. Deploy new contract with bug fixes
2. Use proxy pattern (for future)
3. Pause contract if critical

---

## 📞 Support & Escalation

Create escalation procedure:

```
Level 1: Developer on-call
- Check logs
- Restart services
- Minor fixes

Level 2: DevOps engineer
- Infrastructure issues
- Database issues
- Security incidents

Level 3: Team Lead
- Critical incidents
- Customer communication
- Post-mortems
```

---

## ✅ Deployment Verification Checklist

After deployment, verify:

- [ ] Application loads (no 404s)
- [ ] MetaMask connection works
- [ ] Balance displays correctly
- [ ] Can send payments (testnet)
- [ ] Transactions appear in history
- [ ] QR code generation works
- [ ] Mobile layout is responsive
- [ ] No console errors (F12)
- [ ] HTTPS certificate valid
- [ ] Response time < 2 seconds
- [ ] All pages load correctly
- [ ] Links work properly
- [ ] Mobile view properly scaled
- [ ] Touch controls responsive
- [ ] No 500 errors in logs

---

## 🎓 Maintenance Schedule

**Daily:**
- Monitor uptime
- Check error logs

**Weekly:**
- Review performance metrics
- Check for security updates

**Monthly:**
- Update dependencies: `npm update`
- Review analytics
- Plan improvements

**Quarterly:**
- Security audit
- Performance optimization
- User feedback review

---

## 📝 Deployment Handoff Template

When handing off to operations team:

```markdown
# ArcPay Operations Handoff

## Application Details
- Name: ArcPay
- URL: https://arcpay.yourdomain.com
- Type: Next.js Frontend + Smart Contract
- Deployed: 2026-05-12

## Access Information
- GitHub: [link]
- Vercel: [dashboard link]
- Contract: [explorer link]

## Monitoring
- Errors: [monitoring service]
- Performance: [monitoring service]
- Uptime: [monitoring service]

## Contacts
- Development: [email]
- Operations: [email]
- On-call: [rotation schedule]

## Runbook
- See: [RUNBOOK.md link]

## Emergency Procedures
1. Check status page
2. Review logs
3. Contact on-call
4. Escalate if critical
```

---

**Deployment Complete! 🎉**

Your ArcPay application is now live on Arc Testnet.

**Next Steps:**
1. Announce deployment to users
2. Monitor for issues
3. Collect feedback
4. Plan v1.1 features
5. Consider mainnet when available

**Questions?** See TROUBLESHOOTING.md or ask on Arc Discord.

---

Version: 1.0  
Last Updated: May 2026
