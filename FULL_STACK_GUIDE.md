# 🚀 Student Management System - FULL STACK

Complete Student Management System built with React (Vite), Node.js/Express, and MySQL.

---

## 📋 Project Overview

**Frontend:** React 18 + Vite + Axios + CSS3  
**Backend:** Node.js + Express + MySQL2  
**Database:** MySQL with `student_db` database  

### Features:
✅ Add students  
✅ View all students in table format  
✅ Edit student records  
✅ Delete students  
✅ Automatic grade calculation  
✅ Responsive design  
✅ Error handling  
✅ Real-time API integration  

---

## 📁 Project Structure

```
student-project/
├── backend/
│   ├── server.js          # Express API with 4 endpoints
│   ├── package.json       # Backend dependencies
│   └── node_modules/
│
├── frontend/
│   ├── src/
│   │   ├── main.jsx       # React entry point
│   │   ├── App.jsx        # Main app component
│   │   ├── index.css      # Global styles
│   │   └── components/
│   │       ├── StudentForm.jsx   # Form component
│   │       ├── StudentTable.jsx  # Table component
│   │       └── Alert.jsx         # Alert component
│   ├── index.html         # HTML template
│   ├── vite.config.js     # Vite configuration
│   ├── package.json       # Frontend dependencies
│   └── node_modules/
│
└── Documentation files
```

---

## ⚙️ Backend Setup

### Prerequisites
- MySQL Server running
- Node.js (v14+) installed
- npm installed

### Step 1: Create MySQL Database

Open MySQL and run:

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

**Optional: Insert sample data**
```sql
INSERT INTO students1 (name, subject, marks) VALUES
('John Doe', 'Math', 85),
('Jane Smith', 'English', 92),
('Bob Johnson', 'Science', 78),
('Alice Brown', 'Math', 88);
```

### Step 2: Install Backend Dependencies

```bash
cd backend
npm install
```

### Step 3: Start Backend Server

```bash
npm run dev
# OR
node server.js
```

**Expected Output:**
```
✅ MySQL Connected Successfully
🚀 Server running on http://localhost:5000
```

---

## ⚛️ Frontend Setup

### Prerequisites
- Node.js (v14+) installed
- npm installed

### Step 1: Install Frontend Dependencies

```bash
cd frontend
npm install
```

### Step 2: Start Frontend Dev Server

```bash
npm run dev
```

**Output:**
```
  VITE v5.0.8  ready in 123 ms

  ➜  Local:   http://localhost:3000/
  ➜  press h to show help
```

The app will open automatically in your browser at `http://localhost:3000`

### Step 3: Build for Production (Optional)

```bash
npm run build
```

This creates an optimized production build in the `dist` folder.

---

## 🔌 Backend API Endpoints

### 1. GET /students
Fetch all students

```bash
curl http://localhost:5000/students
```

**Response:**
```json
[
  {
    "id": 1,
    "name": "John Doe",
    "subject": "Math",
    "marks": 85
  }
]
```

### 2. POST /add
Add a new student

```bash
curl -X POST http://localhost:5000/add \
  -H "Content-Type: application/json" \
  -d '{
    "name": "John Doe",
    "subject": "Math",
    "marks": 85
  }'
```

**Response:**
```json
{
  "message": "Student added successfully",
  "id": 1,
  "data": {
    "id": 1,
    "name": "John Doe",
    "subject": "Math",
    "marks": 85
  }
}
```

### 3. PUT /update/:id
Update a student

```bash
curl -X PUT http://localhost:5000/update/1 \
  -H "Content-Type: application/json" \
  -d '{
    "name": "John Doe",
    "subject": "Physics",
    "marks": 90
  }'
```

**Response:**
```json
{
  "message": "Student updated successfully",
  "data": {
    "id": 1,
    "name": "John Doe",
    "subject": "Physics",
    "marks": 90
  }
}
```

### 4. DELETE /delete/:id
Delete a student

```bash
curl -X DELETE http://localhost:5000/delete/1
```

**Response:**
```json
{
  "message": "Student deleted successfully"
}
```

---

## 🎨 Frontend Usage

### Add a Student
1. Open http://localhost:3000
2. Fill in the form:
   - Student Name
   - Subject
   - Marks (0-100)
3. Click "Add Student"

### View Students
- All students appear in the table on the right
- Table shows: ID, Name, Subject, Marks, and Grade

### Edit a Student
1. Click the "Edit" button on any student row
2. Form switches to edit mode
3. Modify the details
4. Click "Update" to save changes

### Delete a Student
1. Click the "Delete" button on any student row
2. Confirm the deletion
3. Student is removed from the database

---

## 🎯 Grading System

Marks are automatically converted to grades:

| Marks | Grade | Color |
|-------|-------|-------|
| 90-100 | A | Green (#28a745) |
| 80-89 | B | Blue (#007bff) |
| 70-79 | C | Orange (#ff9800) |
| 60-69 | D | Red-Orange (#ff6b35) |
| 0-59 | F | Red (#dc3545) |

---

## 🐛 Troubleshooting

### Backend won't start - "MySQL connection error"
**Solution:**
- Ensure MySQL server is running
- Verify credentials in `backend/server.js`
- Check database name is `student_db`
- Check table `students1` exists

### Frontend shows "Failed to fetch students"
**Solution:**
- Ensure backend is running on port 5000
- Check browser console (F12) for CORS errors
- Verify API_URL in `src/App.jsx` matches backend URL

### Port 5000 already in use
**Solution:**
```bash
# Find process using port 5000
netstat -ano | findstr 5000

# Kill the process (replace PID)
taskkill /PID <PID> /F
```

Or change backend port in `server.js`:
```javascript
const PORT = 3001; // Change from 5000
```

And update API_URL in `src/App.jsx`:
```javascript
const API_URL = 'http://localhost:3001'
```

### Port 3000 already in use
**Solution:**
Change port in `frontend/vite.config.js`:
```javascript
server: {
  port: 3001,
  strictPort: false,
}
```

### Frontend won't connect to backend
**Solution:**
1. Check both services are running
2. Open browser console (F12)
3. Look for CORS errors or network errors
4. Verify firewall isn't blocking connections
5. Try direct API call: `http://localhost:5000/students` in browser

---

## 📊 Testing the API

### Using cURL

```bash
# Get all students
curl http://localhost:5000/students

# Add a student
curl -X POST http://localhost:5000/add \
  -H "Content-Type: application/json" \
  -d '{"name":"Test","subject":"Math","marks":75}'

# Update a student
curl -X PUT http://localhost:5000/update/1 \
  -H "Content-Type: application/json" \
  -d '{"name":"Test","subject":"English","marks":80}'

# Delete a student
curl -X DELETE http://localhost:5000/delete/1
```

### Using Postman or Thunder Client
1. Open Postman/Thunder Client
2. Import the API endpoints
3. Test each endpoint with sample data

---

## 🚀 Complete Running Instructions

### Terminal 1: Backend
```bash
cd backend
npm install  # First time only
node server.js
```

### Terminal 2: Frontend
```bash
cd frontend
npm install  # First time only
npm run dev
```

Then open: **http://localhost:3000**

---

## 📦 Dependencies

### Backend
```json
{
  "express": "^5.2.1",
  "mysql2": "^3.20.0",
  "cors": "^2.8.6"
}
```

### Frontend
```json
{
  "react": "^18.2.0",
  "react-dom": "^18.2.0",
  "axios": "^1.6.0",
  "vite": "^5.0.8",
  "@vitejs/plugin-react": "^4.2.1"
}
```

---

## ✅ Verification Checklist

- [ ] MySQL database created
- [ ] `student_db` database exists
- [ ] `students1` table created
- [ ] Backend dependencies installed
- [ ] Backend server running on port 5000
- [ ] Frontend dependencies installed
- [ ] Frontend server running on port 3000
- [ ] Can add students from UI
- [ ] Can view all students
- [ ] Can edit students
- [ ] Can delete students
- [ ] Grades display correctly
- [ ] Responsive on mobile

---

## 🎓 Learning Resources

- [React Official Docs](https://react.dev)
- [Vite Documentation](https://vitejs.dev)
- [Express.js Guide](https://expressjs.com)
- [MySQL Documentation](https://dev.mysql.com/doc)
- [Axios Documentation](https://axios-http.com)

---

## 📝 Notes

- All form inputs are validated before submission
- Marks range is strictly 0-100
- Delete action requires confirmation
- All errors are logged to browser console
- API responses include appropriate HTTP status codes
- CORS is enabled for frontend communication
- Responsive design works on all screen sizes

---

**Version:** 1.0.0  
**Last Updated:** April 1, 2026  
**Status:** ✅ Production Ready