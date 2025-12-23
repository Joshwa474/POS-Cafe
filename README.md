## Josh Cafe Software – Cafe Billing System

Full-stack POS with admin/employee roles, billing, QR payments, PDF invoices, WhatsApp send, and sales reports.

### Stack
- Backend: Node.js, Express, SQLite (`better-sqlite3`), JWT, PDFKit, QRCode.
- Frontend: React + Vite + TypeScript, React Router, Zustand, Axios.
- Integrations: UPI QR string, Meta WhatsApp Cloud API (token-based).

### Project Structure
- `backend/` Express API, DB schema/seed, routes/controllers/services.
- `frontend/` React Vite app (POS UI, admin pages).
- `database/` SQLite file path (by default `database/joshcafe.db`).

### Environment Variables
Set in shell or `.env` (files are blocked by repo policy; create manually):
- `PORT=4000`
- `JWT_SECRET=supersecret`
- `DATABASE_URL=../database/joshcafe.db` (relative to backend)
- `WHATSAPP_API_KEY=your_meta_token`
- `PAYMENT_GATEWAY_KEY=dummy_payment_key`
- `UPI_ID=joshcafe@upi`
- `BASE_URL=http://localhost:4000`
- Frontend: `VITE_API_URL=http://localhost:4000`

### Backend Setup
```bash
cd backend
npm install
npm run seed
npm run dev
```
API runs on `:4000`.

Default admin: `admin@joshcafe.com / admin123` (seeded).

Key endpoints:
- `POST /auth/login`
- `POST /auth/register-employee` (admin)
- `GET/POST/PUT/DELETE /items`
- `POST /bills/create`
- `GET /bills/:id/pdf`
- `POST /bills/:id/send-whatsapp`
- `GET /reports/sales?period=daily|weekly|monthly&groupBy=none|employee|item&format=json|csv|pdf`
- `GET /reports/full-bills?from=YYYY-MM-DD&to=YYYY-MM-DD&format=json|csv|pdf` (detailed bills with item lines)
- `GET /reports/items?from=YYYY-MM-DD&to=YYYY-MM-DD&format=json|csv|pdf` (item-level sales: qty, revenue, avg_price)
- `GET /reports/top-items?from=&to=&top=10&by=quantity|revenue&format=json|csv|pdf`
- `GET /reports/categories?from=&to=&format=json|csv|pdf`
- `GET /reports/employees?from=&to=&format=json|csv|pdf`

### Frontend Setup
```bash
cd frontend
npm install
npm run dev -- --host --port 5173
```
Login → POS/home → Admin/Employees/Reports (admin only).

### Billing Flow
1) Employee logs in.
2) Add items to cart, generate bill → receives UPI QR & bill id.
3) Download PDF invoice; for paid flows mark payment via backend (status field) if needed.
4) Send WhatsApp: POST `/bills/:id/send-whatsapp` with `{ to: "<phone>" }` (international format).

### Seed Data
- 25 menu items (chai, coffee, snacks, combos) in `seed.js`.
- Admin user as above.

### Deterministic seed & E2E tests
- `seed.js` now creates deterministic sample bills and writes `backend/scripts/seed-summary.json` with counts and totals so tests can assert exact values.
- Run the convenience E2E runner locally (requires backend running): `npm run test:e2e` from `backend/`.
- A GitHub Actions workflow `.github/workflows/e2e.yml` is included to run the same E2E tests on push/PR.

### Deployment Notes
- Backend: Render/Railway/Heroku – set env vars, persistent volume/file for SQLite or switch to Postgres by swapping `better-sqlite3` and queries.
- Frontend: Vercel/Netlify – set `VITE_API_URL` to deployed backend.
- Ensure WhatsApp API token & phone number IDs are configured per Meta WhatsApp Cloud API.

### Sample Commands
- Export CSV: `curl -H "Authorization: Bearer <token>" "http://localhost:4000/reports/sales?period=daily&groupBy=employee&format=csv" -o report.csv`
- Invoice PDF: `http://localhost:4000/bills/<id>/pdf`
- Checkout: PATCH `/bills/:id/checkout` with `{ name, email, payment_method }` (payment_method: `cash` or `upi`)
- Send Email: POST `/bills/:id/send-email` with `{ to, name }` (requires SMTP configured via env)

Frontend: In the POS page, a new "Checkout" button prompts for customer name and email. Choosing "Cash" marks bill paid. Choosing "QR / Email" sets payment method to UPI and sends the invoice+QR to the customer's email (SMTP required).

Notes on deletes & reports:
- Deleting an item that appears in existing bills is disallowed (returns 400). Deactivate the item instead.
- Deleting an employee with existing bills is disallowed (returns 400). Deactivate the employee instead.
- Sales report export requires an authenticated admin user; use the "Export CSV" or "Export PDF" buttons in the Reports page to download with your session token.

