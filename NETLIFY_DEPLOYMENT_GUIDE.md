# 🚀 Deployment Guide - Student Management System

## **Issue Fixed: 404 Error on Netlify**

The 404 error was caused by Netlify not knowing how to handle client-side routes. This has been fixed with:

1. **`_redirects` file** - Routes all requests to `index.html` so React can handle routing
2. **`netlify.toml`** - Netlify configuration with proper build settings
3. **Environment variables** - Uses `VITE_API_URL` for flexible API endpoint configuration

---

## **Frontend Deployment (Netlify)**

### Step 1: Connect Your Repository
1. Go to [netlify.com](https://netlify.com)
2. Click "Add new site" → "Import an existing project"
3. Connect your GitHub/GitLab repository

### Step 2: Configure Build Settings
- **Build command:** `cd frontend && npm install && npm run build`
- **Publish directory:** `frontend/dist`
- **Environment variables:**
  - Key: `VITE_API_URL`
  - Value: Your backend API URL (see Backend Deployment section)

### Step 3: Set Environment Variables
In Netlify Dashboard:
1. Go to Site settings → Build & deploy → Environment
2. Add environment variable:
   ```
   VITE_API_URL = https://your-backend-url.com
   ```

### Step 4: Deploy
Click "Deploy site" - Netlify will automatically:
- Run the build command
- Copy the `_redirects` file to `dist/`
- Handle all routing to `index.html`

---

## **Backend Deployment Options**

Your backend API can be deployed to:

### **Option 1: Heroku** (Recommended for beginners)
```bash
# Install Heroku CLI
npm install -g heroku

# Login and deploy
heroku login
cd backend
heroku create your-app-name
git push heroku main
```

Backend URL: `https://your-app-name.herokuapp.com`

### **Option 2: Render** (Free option)
1. Go to [render.com](https://render.com)
2. Create new Web Service
3. Connect your GitHub repository
4. Build command: `cd backend && npm install`
5. Start command: `node server.js`

### **Option 3: Railway** 
1. Go to [railway.app](https://railway.app)
2. Create new project from GitHub
3. Select Node.js environment
4. Deploy automatically

### **Option 4: DigitalOcean App Platform**
1. Go to [digitalocean.com](https://digitalocean.com)
2. Create App → Connect GitHub
3. Configure as Node.js app
4. Deploy

---

## **Database Deployment**

### For MySQL Database:

#### **Option 1: AWS RDS**
1. Create RDS instance (MySQL)
2. Note the endpoint URL
3. Update `backend/server.js` with:
   ```javascript
   const db = mysql.createConnection({
     host: process.env.DB_HOST || "localhost",
     user: process.env.DB_USER || "root",
     password: process.env.DB_PASSWORD || "2007",
     database: process.env.DB_NAME || "student_db"
   });
   ```
4. Set environment variables in your hosting platform

#### **Option 2: Heroku JawsDB**
Automatically provisions MySQL when deploying to Heroku

#### **Option 3: PlanetScale** (MySQL compatible)
1. Create account at [planetscale.com](https://planetscale.com)
2. Create database
3. Get connection string

---

## **Environment Variables to Set**

### Frontend (Netlify)
```
VITE_API_URL=https://your-api-url.com
```

### Backend (Your hosting platform)
```
DB_HOST=your-database-host
DB_USER=your-database-user
DB_PASSWORD=your-database-password
DB_NAME=student_db
NODE_ENV=production
PORT=5000
```

---

## **Troubleshooting**

### Still getting 404 errors?
- Check that `_redirects` file exists in `dist/` folder
- Verify `netlify.toml` is present in project root
- Clear Netlify cache and redeploy

### Backend not connecting?
- Verify `VITE_API_URL` environment variable is set correctly
- Check backend is running on correct port
- Verify database connection in backend logs
- Check CORS is enabled in backend

### Database connection fails?
- Verify connection string is correct
- Check database credentials in environment variables
- Ensure database server is accessible (not blocked by firewall)
- Check that `attendance` and `users` tables exist

---

## **Local Development**

```bash
# Terminal 1: Start Backend
cd backend
npm install
npm start

# Terminal 2: Start Frontend
cd frontend
npm install
npm run dev
```

Frontend: http://localhost:3001  
Backend: http://localhost:5000

---

## **Deployment Checklist**

- [ ] Backend deployed and running
- [ ] Database configured and tables created
- [ ] Frontend environment variables set
- [ ] `_redirects` file in dist folder
- [ ] `netlify.toml` at project root
- [ ] Build completes without errors
- [ ] Frontend loads without 404 errors
- [ ] Login/Register works
- [ ] API calls reach backend successfully

---

## **Quick Deploy Command**

If using GitHub → Netlify automatic deployment:
```bash
git add .
git commit -m "Fix: Add Netlify routing configuration"
git push origin main
```

Netlify will automatically rebuild and deploy! 🚀
