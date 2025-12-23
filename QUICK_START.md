# Quick Start Guide

## IMPORTANT: Stop any running servers first!

## Step 1: Start Backend
Open PowerShell and run:
```powershell
cd "C:\Users\yashw\OneDrive\Documents\Projects\Billing Project\backend"
$env:PORT="4000"
$env:JWT_SECRET="supersecret"
$env:DATABASE_URL="./database/joshcafe_v3.db"
# Optional SMTP settings for sending invoices via email
# $env:SMTP_HOST="smtp.example.com"
# $env:SMTP_PORT=587
# $env:SMTP_USER="you@example.com"
# $env:SMTP_PASS="yourpassword"
# $env:SMTP_FROM="Josh Cafe <noreply@yourdomain.com>"

npm run dev


```

Wait for: `Josh Cafe Software backend running on port 4000`

## Step 2: Start Frontend  
Open a NEW PowerShell window and run:
```powershell
cd "C:\Users\yashw\OneDrive\Documents\Projects\Billing Project\frontend"
$env:VITE_API_URL="http://localhost:4000"
npm run dev
```

Wait for: `Local: http://localhost:5173/`

## Optional: Seed and test reports
- To seed sample data (items, admin user, and deterministic sample bills):
```powershell
cd "C:\Users\yashw\OneDrive\Documents\Projects\Billing Project\backend"
npm run seed
```
- Run extended and detailed report tests locally (requires backend running on :4000):
```powershell
# option A: run tests manually
node scripts/test-login.js    # returns token (JSON with token)
node scripts/test-reports-extended.js <token>
node scripts/test-detailed-report.js <token>

# option B: run the convenience E2E runner (seeds then runs tests)
npm run test:e2e
```
- CI: A GitHub Actions workflow `.github/workflows/e2e.yml` is included to run the same E2E tests on push/PR.


## Step 3: Open Browser
Go to: `http://localhost:5173`

## Login Credentials
- Email: `admin@joshcafe.com`
- Password: `admin123`

---

**OR use the startup scripts:**
- Double-click `start-backend.ps1` (in one terminal)
- Double-click `start-frontend.ps1` (in another terminal)

