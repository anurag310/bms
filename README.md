# Bus Management System - Monorepo (Starter)

This repository contains a starter monorepo for a Bus Management System in Node.js + TypeScript.
It includes:
- `common/` - shared code (prisma client, utils, middleware, config, types)
- `services/auth-service/`
- `services/booking-service/`
- `services/payment-service/`

How to use:
1. Install dependencies (root supports npm workspaces):
   ```
   npm install
   ```
2. Go into a service and run it, or use workspace scripts:
   ```
   npm run start:auth
   ```
3. Each service has its own `package.json`. You may run `npm install` at root to install all workspace deps.

This is a minimal starter to get you going. Add real logic and docker configs as needed.
