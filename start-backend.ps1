# Josh Cafe Software Backend Startup Script
Write-Host "Starting Josh Cafe Software Backend..." -ForegroundColor Green
cd backend
$env:PORT="4000"
$env:JWT_SECRET="supersecret"
$env:DATABASE_URL="./database/joshcafe_v3.db"
npm run dev
