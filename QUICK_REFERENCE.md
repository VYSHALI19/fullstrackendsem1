# 📚 QUICK REFERENCE - Commands

## Database Setup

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

---

## Backend Commands

### Install Dependencies
```bash
cd backend
npm install
```

### Start Server
```bash
node server.js
```

### Expected Output
```
✅ MySQL Connected Successfully
🚀 Server running on http://localhost:5000
```

### Test API
```bash
# In a new terminal
curl http://localhost:5000/students
```

---

## Frontend Commands

### Install Dependencies
```bash
cd frontend
npm install
```

### Start Development Server
```bash
npm run dev
```

### Build for Production
```bash
npm run build
```

### Preview Production Build
```bash
npm run preview
```

---

## Full Running Flow

### Terminal 1 - Backend
```bash
cd "C:\Users\kasireddy vyshali\OneDrive\Desktop\student-project\backend"
node server.js
```

### Terminal 2 - Frontend
```bash
cd "C:\Users\kasireddy vyshali\OneDrive\Desktop\student-project\frontend"
npm run dev
```

### Open in Browser
```
http://localhost:3000
```

---

## API Endpoints Reference

| Method | Endpoint | Purpose |
|--------|----------|---------|
| GET | `/students` | Fetch all students |
| POST | `/add` | Add new student |
| PUT | `/update/:id` | Update student |
| DELETE | `/delete/:id` | Delete student |

---

## Curl Examples

### Add Student
```bash
curl -X POST http://localhost:5000/add \
  -H "Content-Type: application/json" \
  -d "{\"name\":\"John\",\"subject\":\"Math\",\"marks\":85}"
```

### Get Students
```bash
curl http://localhost:5000/students
```

### Update Student
```bash
curl -X PUT http://localhost:5000/update/1 \
  -H "Content-Type: application/json" \
  -d "{\"name\":\"Jane\",\"subject\":\"English\",\"marks\":92}"
```

### Delete Student
```bash
curl -X DELETE http://localhost:5000/delete/1
```

---

## Troubleshooting Commands

### Check if Backend is Running
```bash
curl http://localhost:5000/
```

### Kill Process on Port 5000
```bash
netstat -ano | findstr 5000
taskkill /PID <PID> /F
```

### Kill Process on Port 3000
```bash
netstat -ano | findstr 3000
taskkill /PID <PID> /F
```

### Clear npm Cache
```bash
npm cache clean --force
```

### Reinstall Dependencies (if issues)
```bash
# Backend
cd backend
rm -r node_modules
npm install

# Frontend
cd ../frontend
rm -r node_modules
npm install
```

---

## Environment Variables

Backend uses hardcoded MySQL credentials in `server.js`:
- Host: `localhost`
- User: `root`
- Password: `2007`
- Database: `student_db`

To change, edit `backend/server.js`:
```javascript
const db = mysql.createConnection({
  host: "localhost",
  user: "root",
  password: "2007",
  database: "student_db"
});
```

Frontend API URL in `frontend/src/App.jsx`:
```javascript
const API_URL = 'http://localhost:5000'
```

---

## File Locations

```
student-project/
├── backend/server.js                 ← Main backend server
├── backend/package.json              ← Backend dependencies
├── frontend/src/App.jsx              ← Main React app
├── frontend/src/main.jsx             ← React entry point
├── frontend/src/index.css            ← Global styles
├── frontend/src/components/
│   ├── StudentForm.jsx               ← Form component
│   ├── StudentTable.jsx              ← Table component
│   └── Alert.jsx                     ← Alert component
├── frontend/vite.config.js           ← Vite config
├── FULL_STACK_GUIDE.md               ← Complete documentation
├── QUICK_REFERENCE.md                ← This file
└── install.bat                       ← Auto installer
```

---

## Development Tips

### Enable Hot Reload
Frontend automatically hot-reloads on file changes.

Backend requires manual restart:
```bash
# Stop with Ctrl+C
# Run again:
node server.js
```

### Check Network Requests
Open browser DevTools → Network tab → Monitor API calls

### View Server Logs
Backend logs all requests and errors to console.

### Use React DevTools
Install React Developer Tools extension for better debugging.

---

## Version Info

- Node.js: v14+ required
- React: 18.2.0
- Vite: 5.0.8
- Express: 5.2.1
- MySQL: 5.7+
- MySQL2: 3.20.0
- Axios: 1.6.0

---

Last Updated: April 1, 2026