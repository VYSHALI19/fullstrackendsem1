# 🚀 QUICK START GUIDE

## Prerequisites
- ✅ MySQL Server running
- ✅ Node.js installed
- ✅ Database created with table

## MySQL Setup (One-time)

Open MySQL Command Line or MySQL Workbench:

```sql
CREATE DATABASE student_db;
USE student_db;

CREATE TABLE students1 (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  subject VARCHAR(100) NOT NULL,
  marks INT NOT NULL CHECK (marks >= 0 AND marks <= 100)
);
```

## Run the Application

### Terminal 1: Backend Server (REQUIRED)
```powershell
cd "C:\Users\kasireddy vyshali\OneDrive\Desktop\student-project\backend"
npm install
node server.js
```

**Expected Output:**
```
Server running on port 5000
MySQL Connected
```

### Terminal 2: Frontend (CHOOSE ONE OPTION)

**Option A: Direct Browser (Easiest)**
- Navigate to: `C:\Users\kasireddy vyshali\OneDrive\Desktop\student-project\frontend`
- Right-click `index.html`
- Select "Open with" → Choose your browser
- Your app will load at the browser's file path

**Option B: Local HTTP Server**
```powershell
cd "C:\Users\kasireddy vyshali\OneDrive\Desktop\student-project\frontend"
npx http-server . -p 8000
```
Then open: `http://localhost:8000`

**Option C: Python Server (if installed)**
```powershell
cd "C:\Users\kasireddy vyshali\OneDrive\Desktop\student-project\frontend"
python -m http.server 8000
```

---

## ✅ Verification Checklist

- [ ] MySQL Database created with `student_db` database and `students1` table
- [ ] Backend running: `http://localhost:5000/` returns message
- [ ] Backend shows "MySQL Connected" in console
- [ ] Frontend loads in browser
- [ ] Can add students in Admin Panel
- [ ] Can view analytics

---

## Features Available

### 👨‍💼 Admin Panel
- Add students
- View all students
- Edit student records
- Delete students

### 📊 Analytics & Reports
- Overall statistics
- Subject-wise analysis
- Comprehensive reports
- Top performers

### 👤 Student Portal
- Search your performance
- View grades

---

## Troubleshooting

**Backend won't connect to MySQL?**
- Verify MySQL is running
- Check credentials in `backend/server.js` match your MySQL setup

**Frontend showing errors in console?**
- Press F12 to open Developer Tools
- Check Console tab for specific errors
- Ensure backend is running on `http://localhost:5000`

**Port 5000 already in use?**
- Find and close the process using port 5000
- Or modify port in `server.js` and update `API_URL` in `index.html`
