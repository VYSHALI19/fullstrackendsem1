# 🚀 Complete Full-Stack Deployment Guide

> **Your Stack:** Frontend (React) + Backend (Node.js) + Database (MySQL)

---

## **📋 Table of Contents**
1. [Step 1: Push Project to GitHub](#step-1-push-project-to-github)
2. [Step 2: Deploy Backend to Render](#step-2-deploy-backend-to-render)
3. [Step 3: Deploy Frontend to Vercel](#step-3-deploy-frontend-to-vercel)
4. [Step 4: Connect Frontend & Backend](#step-4-connect-frontend--backend)
5. [Step 5: Environment Variables](#step-5-environment-variables)
6. [Step 6: Fix Common Errors](#step-6-fix-common-errors)
7. [Step 7: Final Testing](#step-7-final-testing)

---

# **Step 1: Push Project to GitHub** 🔗

### **1.1 Initialize Git (if not already done)**

```bash
cd c:\Users\kasireddy\ vyshali\OneDrive\Desktop\student-project
git init
git add .
git commit -m "Initial commit: Full-stack student management system"
```

### **1.2 Create GitHub Repository**

1. Go to [github.com](https://github.com)
2. Sign in or create account
3. Click **"New"** button (top right)
4. Name it: `student-management-system`
5. Choose **Public** (for free deployment)
6. Click **"Create repository"**

### **1.3 Connect Local Repo to GitHub**

```bash
git remote add origin https://github.com/YOUR-USERNAME/student-management-system.git
git branch -M main
git push -u origin main
```

✅ **Your project is now on GitHub!**

---

# **Step 2: Deploy Backend to Render** ⚙️

### **2.1 Backend Configuration Files**

Create these files in your backend directory:

#### **A. `backend/Procfile`** (for Render process)
```
web: node server.js
```

#### **B. Update `backend/server.js`**

Change port configuration:

```javascript
// OLD (localhost only)
const PORT = 5000;
app.listen(PORT, () => {
  console.log(`🚀 Server running on http://localhost:${PORT}`);
});

// NEW (works on Render)
const PORT = process.env.PORT || 5000;
app.listen(PORT, () => {
  console.log(`🚀 Server running on port ${PORT}`);
});
```

#### **C. Update Database Connection in `backend/server.js`**

Change from hardcoded credentials to environment variables:

**OLD:**
```javascript
const db = mysql.createConnection({
  host: "localhost",
  user: "root",
  password: "2007",
  database: "student_db"
});
```

**NEW:**
```javascript
const db = mysql.createConnection({
  host: process.env.DB_HOST || "localhost",
  user: process.env.DB_USER || "root",
  password: process.env.DB_PASSWORD || "2007",
  database: process.env.DB_NAME || "student_db",
  waitForConnections: true,
  connectionLimit: 10,
  queueLimit: 0
});
```

### **2.2 Add `.env.example` to Backend**

Create `backend/.env.example`:

```env
# Database Configuration
DB_HOST=your-mysql-host.com
DB_USER=your_username
DB_PASSWORD=your_password
DB_NAME=student_db

# Server Configuration
PORT=5000
NODE_ENV=production
```

### **2.3 Deploy to Render**

1. Go to [render.com](https://render.com)
2. Sign up with GitHub
3. Click **"New +"** → **"Web Service"**
4. Select your GitHub repository: `student-management-system`
5. **Configure:**
   - **Name:** `student-management-api`
   - **Root Directory:** `backend`
   - **Runtime:** `Node`
   - **Build Command:** `npm install`
   - **Start Command:** `npm start`

6. Click **"Create Web Service"**

### **2.4 Add Database Connection String in Render**

1. In your Render dashboard, go to your web service
2. Click **"Environment"** tab
3. Add these variables:

| Key | Value |
|-----|-------|
| `DB_HOST` | Your MySQL host (e.g., `db.onrender.com`) |
| `DB_USER` | Your MySQL username |
| `DB_PASSWORD` | Your MySQL password |
| `DB_NAME` | `student_db` |
| `PORT` | `5000` |
| `NODE_ENV` | `production` |

4. Click **"Save"**

### **2.5 Database Setup for Production**

#### **Option A: Use MySQL Database on Render**

1. Go to Render Dashboard
2. Click **"New +"** → **"MySQL"**
3. Create database with same credentials as above
4. Get connection string

#### **Option B: Use PlanetScale (Recommended Free Option)**

1. Go to [planetscale.com](https://planetscale.com)
2. Sign up with GitHub
3. Create new database
4. Get connection string and use in Render environment variables

#### **Option C: Use AWS RDS**

1. Go to [AWS RDS](https://console.aws.amazon.com/rds)
2. Create MySQL instance
3. Get endpoint and connection credentials
4. Use in Render environment variables

### **2.6 Initialize Database Tables**

Run this SQL on your production database:

```sql
-- Create users table
CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  role ENUM('student', 'teacher') NOT NULL DEFAULT 'student',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create attendance table
CREATE TABLE IF NOT EXISTS attendance (
  id INT AUTO_INCREMENT PRIMARY KEY,
  student_id INT NOT NULL,
  date DATE NOT NULL,
  status ENUM('present', 'absent', 'late') NOT NULL DEFAULT 'present',
  remarks TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE,
  UNIQUE KEY unique_student_date (student_id, date)
);
```

✅ **Backend is now deployed! You'll get a URL like:**
```
https://student-management-api.onrender.com
```

---

# **Step 3: Deploy Frontend to Vercel** 🎨

### **3.1 Create `.vercelignore`**

In `frontend/` create `.vercelignore`:

```
node_modules
.git
.env.local
.env
dist (if building locally)
```

### **3.2 Update `frontend/vite.config.js`**

```javascript
import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'

export default defineConfig({
  plugins: [react()],
  server: {
    port: 3000,
    strictPort: false,
  },
  build: {
    outDir: 'dist',
    sourcemap: false,
  },
})
```

### **3.3 Create `frontend/.env.example`**

```env
# API Configuration
VITE_API_URL=http://localhost:5000
```

### **3.4 Deploy to Vercel**

1. Go to [vercel.com](https://vercel.com)
2. Sign up with GitHub
3. Click **"Import Project"**
4. Select your `student-management-system` repository
5. **Configure:**
   - **Framework:** Vite
   - **Root Directory:** `frontend`
   - **Build Command:** `npm run build`
   - **Output Directory:** `dist`

6. Click **"Deploy"**

✅ **Frontend is deployed! You'll get a URL like:**
```
https://student-management-system.vercel.app
```

---

# **Step 4: Connect Frontend & Backend** 🔌

### **4.1 Add Environment Variable to Vercel**

1. Go to Vercel Dashboard
2. Select your project: `student-management-system`
3. Click **"Settings"** → **"Environment Variables"**
4. Add new variable:
   - **Name:** `VITE_API_URL`
   - **Value:** `https://student-management-api.onrender.com`
   - **Scope:** Production, Preview, Development

5. Click **"Save"**

### **4.2 Update Frontend API Configuration**

Update all these files to use the environment variable:

#### **File: `frontend/src/components/Login.jsx`**

Change from:
```javascript
const API_URL = 'http://localhost:5000'
```

To:
```javascript
const API_URL = import.meta.env.VITE_API_URL || 'http://localhost:5000'
```

**Do the same for these files:**
- `frontend/src/components/LoginWithCaptcha.jsx`
- `frontend/src/components/StudentPortal.jsx`
- `frontend/src/components/TeacherPortal.jsx`
- Any other file using API

### **4.3 Update Backend CORS Configuration**

In `backend/server.js`, update CORS:

**OLD:**
```javascript
app.use(cors());
```

**NEW:**
```javascript
const allowedOrigins = [
  'http://localhost:3000',
  'http://localhost:3001',
  'https://student-management-system.vercel.app',
  process.env.FRONTEND_URL
];

app.use(cors({
  origin: function (origin, callback) {
    if (!origin || allowedOrigins.indexOf(origin) !== -1) {
      callback(null, true);
    } else {
      callback(new Error('Not allowed by CORS'));
    }
  },
  credentials: true
}));
```

### **4.4 Add Environment Variable to Render**

In Render Dashboard for your backend:
1. Go to **"Environment"**
2. Add:
   - **Name:** `FRONTEND_URL`
   - **Value:** `https://student-management-system.vercel.app`

---

# **Step 5: Environment Variables** 🔐

### **5.1 Create Production `.env` Files**

No `.env` files should be committed to GitHub!

Add to `.gitignore`:
```
.env
.env.local
.env.*.local
backend/.env
frontend/.env.local
node_modules/
dist/
```

### **5.2 Local Development Setup**

Create `frontend/.env.local`:
```env
VITE_API_URL=http://localhost:5000
```

Create `backend/.env`:
```env
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=2007
DB_NAME=student_db
PORT=5000
NODE_ENV=development
```

### **5.3 Production Variables**

Set these on each platform:

**Render (Backend):**
- `DB_HOST` - Your MySQL host
- `DB_USER` - Database user
- `DB_PASSWORD` - Database password
- `DB_NAME` - Database name
- `PORT` - 5000
- `NODE_ENV` - production
- `FRONTEND_URL` - Your Vercel URL

**Vercel (Frontend):**
- `VITE_API_URL` - Your Render backend URL

---

# **Step 6: Fix Common Errors** 🐛

### **Error 1: CORS Error**

**Error Message:**
```
Access to XMLHttpRequest blocked by CORS policy
```

**Fix in `backend/server.js`:**
```javascript
const cors = require('cors');

app.use(cors({
  origin: '*',
  credentials: true,
  methods: ['GET', 'POST', 'PUT', 'DELETE', 'OPTIONS'],
  allowedHeaders: ['Content-Type', 'Authorization']
}));
```

### **Error 2: 404 Not Found on Frontend Routes**

Already fixed with `_redirects` file!

Make sure these exist:
- `frontend/public/_redirects` with content: `/* /index.html 200`
- `netlify.toml` (if using Netlify)
- or use Vercel's automatic SPA routing

### **Error 3: Database Connection Timeout**

**In `backend/server.js`:**
```javascript
const db = mysql.createConnection({
  host: process.env.DB_HOST,
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  database: process.env.DB_NAME,
  waitForConnections: true,
  connectionLimit: 10,
  queueLimit: 0,
  enableKeepAlive: true,
  keepAliveInitialDelayMs: 0,
  connectTimeout: 10000
});

db.on('error', (err) => {
  console.error('Database error:', err);
  if (err.code === 'PROTOCOL_CONNECTION_LOST') {
    // Handle timeout
  }
});
```

### **Error 4: POST Requests Failing**

Make sure backend accepts JSON:

```javascript
app.use(express.json());
app.use(express.urlencoded({ limit: '50mb', extended: true }));
```

### **Error 5: Cannot Find Module**

Run this on each platform:
```bash
npm install
```

Or create `package-lock.json`:
```bash
npm ci
```

### **Error 6: Port Already in Use**

Use dynamic port in `backend/server.js`:
```javascript
const PORT = process.env.PORT || 5000;
```

---

# **Step 7: Final Testing** ✅

### **7.1 Test Backend**

```bash
curl https://student-management-api.onrender.com/

# Should return:
# {"message":"Backend API is running on port 5000"}
```

### **7.2 Test Frontend**

1. Open your Vercel URL in browser
2. You should see the login page
3. Test CAPTCHA verification
4. Try logging in

### **7.3 Test API Connection**

1. Open browser DevTools (F12)
2. Go to **Network** tab
3. Try logging in
4. Check that POST request goes to your backend URL
5. Check response status is 200

### **7.4 Test Database**

1. Create a new user via register
2. Check that data appears in your MySQL database
3. Try marking attendance
4. Verify attendance record in database

---

# **📊 Deployment Summary**

| Component | Local | Production |
|-----------|-------|------------|
| Frontend | `http://localhost:3001` | `https://student-management-system.vercel.app` |
| Backend | `http://localhost:5000` | `https://student-management-api.onrender.com` |
| Database | `localhost:3306` | PlanetScale / AWS RDS / Render MySQL |

---

# **🔗 Quick Links**

- **GitHub:** https://github.com/YOUR-USERNAME/student-management-system
- **Frontend:** https://student-management-system.vercel.app
- **Backend:** https://student-management-api.onrender.com
- **API Docs:** https://student-management-api.onrender.com/ (health check)

---

# **📞 Support**

If you encounter issues:

1. Check Render/Vercel logs
2. Verify environment variables
3. Check CORS settings
4. Verify database connectivity
5. Test with curl/Postman

**Commands:**

```bash
# Check backend logs (Render)
# Go to your service and click "Logs"

# Check frontend logs (Vercel)
# Go to your project and click "Deployments" → "Logs"

# Local debugging
npm run dev

# Build locally
npm run build
```

---

**✨ Your application is now deployed globally!** 🎉
