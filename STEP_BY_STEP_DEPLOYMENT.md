# 🚀 Complete Step-by-Step Deployment Guide
## Full-Stack Project: GitHub → Render → Vercel

### **Your Project Structure**
```
student-project/
├── backend/          (Node.js + Express + MySQL)
├── frontend/         (React + Vite)
├── database/         (SQL scripts)
└── configuration files
```

---

# ✅ STEP 1: Prepare Your Project

## **1.1 Create Backend `.env` File**

Create file: `backend/.env`

```env
# Database Configuration
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=2007
DB_NAME=student_db
PORT=5000
NODE_ENV=development
FRONTEND_URL=http://localhost:3001
```

## **1.2 Create Frontend `.env.local` File**

Create file: `frontend/.env.local`

```env
VITE_API_URL=http://localhost:5000
```

## **1.3 Test Locally**

**Terminal 1 - Backend:**
```bash
cd backend
npm install
npm start
```

Expected output: `🚀 Server running on port 5000 (development)`

**Terminal 2 - Frontend:**
```bash
cd frontend
npm install
npm run dev
```

Expected output: `✓ Local: http://localhost:3001/`

✅ Both should run without errors!

---

# ✅ STEP 2: Push to GitHub

## **2.1 Initialize Git Repository**

Copy & paste these commands in PowerShell:

```powershell
cd "C:\Users\kasireddy vyshali\OneDrive\Desktop\student-project"

# Check if git is initialized
git status

# If error "not a git repository", run:
git init
```

## **2.2 Create `.gitignore` File**

This file already exists in your project root. It prevents sensitive files from being uploaded.

**File: `.gitignore`** (already created, verify it contains):

```
node_modules/
.env
.env.local
.env.production
.DS_Store
npm-debug.log
dist/
build/
```

## **2.3 Add Files to Git**

```powershell
cd "C:\Users\kasireddy vyshali\OneDrive\Desktop\student-project"

git add .
git commit -m "Initial commit: Full-stack student management system"
```

## **2.4 Create Repository on GitHub**

1. Go to [github.com](https://github.com)
2. Sign in or create account
3. Click **"New"** (top right)
4. **Repository name:** `student-management-system`
5. Choose **PUBLIC** (required for free deployments)
6. Click **"Create repository"**

## **2.5 Connect Local Repository to GitHub**

Copy these commands from your GitHub repo page and run in PowerShell:

```powershell
cd "C:\Users\kasireddy vyshali\OneDrive\Desktop\student-project"

git remote add origin https://github.com/YOUR-USERNAME/student-management-system.git
git branch -M main
git push -u origin main
```

**Replace `YOUR-USERNAME` with your actual GitHub username!**

## **2.6 Verify Upload**

- Go to your repository: `https://github.com/YOUR-USERNAME/student-management-system`
- You should see all your files uploaded ✅

---

# ✅ STEP 3: Deploy Backend on Render

## **3.1 Go to Render**

1. Open [render.com](https://render.com)
2. Click **"Sign up"** (choose "Sign up with GitHub")
3. Authorize Render to access your GitHub

## **3.2 Create Web Service**

1. Click **"Dashboard"** (after logging in)
2. Click **"New +"** button
3. Select **"Web Service"**
4. Select repository: **`student-management-system`**
5. Click **"Connect"**

## **3.3 Configure Web Service**

Fill in these fields:

| Field | Value |
|-------|-------|
| **Name** | `student-management-api` |
| **Root Directory** | `backend` |
| **Runtime** | `Node` |
| **Build Command** | `npm install` |
| **Start Command** | `npm start` |
| **Plan** | Free |

## **3.4 Add Database Connection String**

Click **"Advanced"** at bottom, then add these environment variables:

| Key | Value |
|-----|-------|
| `DB_HOST` | `localhost` (for now) |
| `DB_USER` | `root` |
| `DB_PASSWORD` | `2007` |
| `DB_NAME` | `student_db` |
| `PORT` | `5000` |
| `NODE_ENV` | `production` |
| `FRONTEND_URL` | (leave blank for now, update later) |

## **3.5 Deploy**

Click **"Create Web Service"**

Wait 3-5 minutes for deployment...

**You'll get a URL like:** `https://student-management-api.onrender.com`

✅ **Copy this URL - you'll need it for the frontend!**

## **3.6 Fix Database Connection Issues (If Needed)**

If you see database connection errors:

### **Option A: Use PlanetScale (Recommended)**

1. Go to [planetscale.com](https://planetscale.com)
2. Sign up with GitHub
3. Create database: `student_db`
4. Get connection string
5. In Render dashboard, update environment variables:
   - `DB_HOST` = your PlanetScale host
   - `DB_USER` = your PlanetScale user
   - `DB_PASSWORD` = your PlanetScale password

### **Option B: Use AWS RDS**

1. Go to [aws.amazon.com](https://aws.amazon.com)
2. Create MySQL RDS instance
3. Get connection endpoint
4. Update Render environment variables

### **Option C: Use Render MySQL (Premium)**

1. In Render dashboard, click **"New +"**
2. Select **"MySQL"**
3. Configure and deploy
4. Update database credentials in web service

---

# ✅ STEP 4: Deploy Frontend on Vercel

## **4.1 Go to Vercel**

1. Open [vercel.com](https://vercel.com)
2. Click **"Sign Up"** (choose "Sign up with GitHub")
3. Authorize Vercel to access your GitHub

## **4.2 Import Project**

1. Click **"Add New..."** (top right)
2. Select **"Project"**
3. Select repository: **`student-management-system`**
4. Click **"Import"**

## **4.3 Configure Project**

Fill in these fields:

| Field | Value |
|-------|-------|
| **Project Name** | `student-management` |
| **Framework** | `Vite` |
| **Root Directory** | `frontend` |
| **Build Command** | `npm run build` |
| **Output Directory** | `dist` |
| **Node Version** | `18.x` |

## **4.4 Add Environment Variables**

1. Click **"Environment Variables"**
2. Add this variable:

| Name | Value |
|------|-------|
| `VITE_API_URL` | `https://student-management-api.onrender.com` |

(Replace with your actual Render backend URL)

## **4.5 Deploy**

Click **"Deploy"**

Wait 2-3 minutes...

**You'll get a URL like:** `https://student-management-xxxx.vercel.app`

✅ **This is your live frontend URL!**

---

# ✅ STEP 5: Connect Frontend with Backend

## **5.1 Update Vercel Environment Variable**

The frontend needs to know your backend URL:

1. In Vercel dashboard, select your project
2. Go to **"Settings"** → **"Environment Variables"**
3. Update `VITE_API_URL`:
   - **Value:** `https://student-management-api.onrender.com`
   - **Scope:** Production, Preview, Development

4. Click **"Save"**

## **5.2 Redeploy Frontend**

1. Go to **"Deployments"** tab
2. Click the 3 dots **"..."** on latest deployment
3. Click **"Redeploy"**

Wait for redeployment to complete...

✅ **Frontend is now connected to backend!**

---

# ✅ STEP 6: Test Your Deployment

## **6.1 Test Backend Health Check**

Open in your browser (or use curl):

```
https://student-management-api.onrender.com/
```

**Expected response:**
```json
{"message":"Backend API is running"}
```

## **6.2 Test Frontend**

Open in your browser:

```
https://student-management-xxxx.vercel.app
```

**You should see:**
- Login page loads
- CAPTCHA verification works
- No 404 errors

## **6.3 Test Login Functionality**

1. Register new account (if database is set up)
2. Try to login
3. Check browser console (F12) for errors

If you see errors, check:
- Environment variables are set correctly
- Backend URL is accessible
- Database is connected

---

# ✅ STEP 7: Fix Common Issues

## **Issue 1: Backend gets 404 Error**

**Solution:** Make sure Render web service is running
- Go to Render dashboard
- Check "Logs" tab for errors
- Verify environment variables

## **Issue 2: Frontend can't connect to backend**

**Solution:** Update VITE_API_URL environment variable
- Go to Vercel Settings → Environment Variables
- Set `VITE_API_URL` to your Render URL
- Redeploy frontend

## **Issue 3: Database Connection Error**

**Backend logs show**: `MySQL connection error`

**Solution:**
```
1. Set up PlanetScale or AWS RDS
2. Update Render environment variables
3. Run database initialization SQL
4. Restart backend service
```

## **Issue 4: CORS Error**

**Browser console shows**: `Access to XMLHttpRequest blocked by CORS`

**Solution:** Already fixed in your code! The backend now accepts requests from Vercel URLs.

## **Issue 5: Vercel Build Fails**

**Solution in Vercel dashboard:**
1. Go to Deployments
2. Check build logs for errors
3. Common fixes:
   - Install missing packages: `npm install axios`
   - Clear build cache and redeploy

---

# 📋 Quick Reference Commands

## **Local Development**

```bash
# Backend
cd backend
npm install
npm start

# Frontend (in new terminal)
cd frontend
npm install
npm run dev
```

## **Build for Production**

```bash
# Backend (no build needed)
npm ci

# Frontend
cd frontend
npm run build
```

## **Git Commands**

```bash
# Push changes
git add .
git commit -m "Your message"
git push origin main

# Check status
git status

# View logs
git log
```

## **Test API Locally**

```bash
# Health check
curl http://localhost:5000/

# Test login (using curl or Postman)
curl -X POST http://localhost:5000/login \
  -H "Content-Type: application/json" \
  -d "{\"email\":\"test@example.com\",\"password\":\"password\"}"
```

---

# 🔗 Your Deployment URLs

After deployment, you'll have:

| Service | URL |
|---------|-----|
| **Frontend** | `https://student-management-xxxx.vercel.app` |
| **Backend API** | `https://student-management-api.onrender.com` |
| **GitHub Repo** | `https://github.com/YOUR-USERNAME/student-management-system` |

---

# ✨ Final Checklist

- [ ] Project pushed to GitHub
- [ ] Backend deployed on Render
- [ ] Frontend deployed on Vercel
- [ ] Environment variables configured
- [ ] Frontend URL set in Vercel
- [ ] Backend URL set in Render (FRONTEND_URL)
- [ ] Frontend can connect to backend
- [ ] Login form works
- [ ] Database connection working

---

# 📞 Troubleshooting

If something doesn't work:

1. **Check Render Logs:**
   - Go to Render dashboard → Your service → Logs

2. **Check Vercel Logs:**
   - Go to Vercel dashboard → Deployments → Click deployment → Logs

3. **Check Frontend Browser Console:**
   - Open your Vercel URL
   - Press F12 → Console tab
   - Look for error messages

4. **Test API with Postman:**
   - Download [Postman](https://postman.com)
   - Test: POST `https://student-management-api.onrender.com/login`
   - Check response

5. **Check Git Push:**
   ```bash
   git status
   git log --oneline
   ```

---

**🎉 Your full-stack application is now live online!**

Bookmark your Vercel URL to access it anytime! 🚀
