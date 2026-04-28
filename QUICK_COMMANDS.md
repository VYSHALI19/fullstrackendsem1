# 🎯 Quick Commands Reference
## Copy & Paste Ready Commands

---

# 1️⃣ GITHUB PUSH (Copy & Paste These Commands)

## PowerShell Commands:

```powershell
# Navigate to project
cd "C:\Users\kasireddy vyshali\OneDrive\Desktop\student-project"

# Initialize git (if needed)
git init

# Add all files
git add .

# Create first commit
git commit -m "Initial commit: Full-stack student management system"

# Add GitHub remote
git remote add origin https://github.com/YOUR-USERNAME/student-management-system.git

# Push to GitHub
git branch -M main
git push -u origin main
```

**⚠️ REPLACE `YOUR-USERNAME` with your actual GitHub username!**

---

# 2️⃣ RENDER BACKEND SETUP

## Environment Variables to Set in Render:

```
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=2007
DB_NAME=student_db
PORT=5000
NODE_ENV=production
FRONTEND_URL=https://student-management-xxxx.vercel.app
```

## Render Build Settings:

| Field | Value |
|-------|-------|
| Root Directory | `backend` |
| Build Command | `npm install` |
| Start Command | `npm start` |

---

# 3️⃣ VERCEL FRONTEND SETUP

## Environment Variables to Set in Vercel:

```
VITE_API_URL=https://student-management-api.onrender.com
```

## Vercel Build Settings:

| Field | Value |
|-------|-------|
| Root Directory | `frontend` |
| Build Command | `npm run build` |
| Output Directory | `dist` |
| Node Version | `18.x` |
| Environment | Production, Preview, Development |

---

# 4️⃣ LOCAL TESTING COMMANDS

## Start Backend (Terminal 1):

```bash
cd backend
npm install
npm start
```

Expected: `✅ MySQL Connected Successfully`

## Start Frontend (Terminal 2):

```bash
cd frontend
npm install
npm run dev
```

Expected: `✓ Local: http://localhost:3001/`

## Test in Browser:

```
Frontend: http://localhost:3001
Backend: http://localhost:5000
```

---

# 5️⃣ BUILD FOR PRODUCTION

## Frontend Build:

```bash
cd frontend
npm install
npm run build
```

This creates `dist/` folder ready for Vercel.

## Backend Build:

```bash
cd backend
npm install
npm ci
```

No build step needed for Node.js!

---

# 6️⃣ TROUBLESHOOTING COMMANDS

## Check Git Status:

```bash
git status
git log --oneline
```

## Clear npm Cache:

```bash
npm cache clean --force
```

## Reinstall Dependencies:

```bash
# Backend
cd backend
rm package-lock.json
npm install

# Frontend
cd frontend
rm package-lock.json
npm install
```

## Test Backend API Health:

```bash
# From PowerShell
Invoke-WebRequest https://student-management-api.onrender.com/
```

## Push New Changes:

```bash
git add .
git commit -m "Your commit message"
git push origin main
```

---

# 7️⃣ CURL COMMANDS FOR API TESTING

## Test Backend Health Check:

```bash
curl https://student-management-api.onrender.com/
```

## Test Login Endpoint:

```bash
curl -X POST https://student-management-api.onrender.com/login \
  -H "Content-Type: application/json" \
  -d "{\"email\":\"test@example.com\",\"password\":\"password123\"}"
```

## Test Registration:

```bash
curl -X POST https://student-management-api.onrender.com/register \
  -H "Content-Type: application/json" \
  -d "{\"name\":\"John Doe\",\"email\":\"john@example.com\",\"password\":\"password123\",\"role\":\"student\"}"
```

---

# 8️⃣ ENVIRONMENT VARIABLES SETUP

## Backend `.env` (Development):

```env
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=2007
DB_NAME=student_db
PORT=5000
NODE_ENV=development
FRONTEND_URL=http://localhost:3001
```

## Backend `.env.production` (Production):

```env
DB_HOST=your-planetscale-host.com
DB_USER=your_username
DB_PASSWORD=your_password
DB_NAME=student_db
PORT=5000
NODE_ENV=production
FRONTEND_URL=https://student-management-xxxx.vercel.app
```

## Frontend `.env.local` (Development):

```env
VITE_API_URL=http://localhost:5000
```

## Frontend `.env.production` (Production):

```env
VITE_API_URL=https://student-management-api.onrender.com
```

---

# 9️⃣ DEPLOYMENT CHECKLIST

Execute in order:

### ✅ Step 1: Prepare Locally
```powershell
cd "C:\Users\kasireddy vyshali\OneDrive\Desktop\student-project"

# Create .env files
# Updated: backend/server.js
# Updated: frontend API URLs
# Run local tests: npm run dev (both)
```

### ✅ Step 2: Push to GitHub
```powershell
git add .
git commit -m "Deployment ready"
git push origin main
```

### ✅ Step 3: Deploy Backend (Render)
1. Connect GitHub repo
2. Set environment variables
3. Deploy

### ✅ Step 4: Deploy Frontend (Vercel)
1. Connect GitHub repo
2. Set VITE_API_URL environment variable
3. Deploy

### ✅ Step 5: Test
```bash
# Test backend health
curl https://student-management-api.onrender.com/

# Test frontend loads
Open: https://student-management-xxxx.vercel.app

# Test login endpoint
```

---

# 🔟 COMMON ERRORS & FIXES

| Error | Command to Fix |
|-------|---|
| `npm ERR! code ERESOLVE` | `npm install --legacy-peer-deps` |
| `Module not found` | `npm install` |
| `Port already in use` | Change PORT in .env |
| `CORS error` | Already fixed in server.js |
| `404 on frontend routes` | Already fixed with _redirects |

---

# 📊 FINAL URLS

After deployment:

```
Frontend: https://student-management-xxxx.vercel.app
Backend:  https://student-management-api.onrender.com
GitHub:   https://github.com/YOUR-USERNAME/student-management-system
```

---

**⚡ Ready to deploy? Start with Step 1: GitHub Push!**
