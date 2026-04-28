# Student Performance Analytics & Reporting System

A comprehensive web application for tracking, analyzing, and improving student academic performance with detailed reporting capabilities.

## Project Overview

**FSAD-P529:** Develop a student performance analytics and reporting system that:
- Allows **Admin (Teachers)** to input and analyze student performance data
- Generates comprehensive **reports** with analytics
- Provides actionable recommendations for improvement
- Allows **Students** to view their academic progress

---

## Features

### 👨‍💼 Admin Panel
- ➕ Add student performance records (Name, Subject, Marks)
- 📋 View all students with their performance data
- ✏️ Edit student records
- 🗑️ Delete student records
- Real-time data management

### 📊 Analytics & Reports
- **Overall Statistics**: Average marks, total students, highest marks
- **Subject-wise Analysis**: Filter performance by subject, view average marks per subject
- **Comprehensive Reports**: Subject-wise performance summary with average, highest, and lowest marks
- **Top Performers**: View students with highest marks
- **Grade Assignment**: Automatic grade calculation (A, B, C, D, F)

### 👤 Student Portal
- 🔍 Search personal performance by name
- 📈 View all marks across subjects
- 📊 Track academic progress
- 📋 See assigned grades

---

## Tech Stack

### Backend
- **Node.js** with Express.js
- **MySQL** for database
- **CORS** for cross-origin requests
- **MySQL2** driver

### Frontend
- **HTML5** with semantic structure
- **CSS3** with responsive design
- **Vanilla JavaScript** (no frameworks)
- **Fetch API** for backend communication

---

## Project Structure

```
student-project/
├── backend/
│   ├── package.json          # Backend dependencies
│   ├── server.js             # Express server with all routes
│   └── node_modules/
├── frontend/
│   ├── package.json          # Frontend dependencies (minimal)
│   ├── index.html            # Complete frontend application
│   └── node_modules/
└── README.md                 # This file
```

---

## Prerequisites

1. **Node.js** (v14 or higher)
2. **MySQL Server** (v5.7 or higher)
3. **npm** (comes with Node.js)

---

## Setup Instructions

### Step 1: Create MySQL Database

Open MySQL and run:

```sql
-- Create database
CREATE DATABASE student_db;

-- Use the database
USE student_db;

-- Create students table
CREATE TABLE students1 (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  subject VARCHAR(100) NOT NULL,
  marks INT NOT NULL CHECK (marks >= 0 AND marks <= 100)
);

-- Optional: Insert sample data
INSERT INTO students1 (name, subject, marks) VALUES
('John Doe', 'Math', 85),
('Jane Smith', 'English', 92),
('Bob Johnson', 'Science', 78),
('Alice Brown', 'Math', 88),
('Charlie Davis', 'English', 95);
```

### Step 2: Setup Backend

```bash
# Navigate to backend directory
cd backend

# Install dependencies
npm install

# Start the server
npm run dev
# OR
node server.js
```

The server will run on `http://localhost:5000`

Expected output:
```
Server running on port 5000
MySQL Connected
```

### Step 3: Setup Frontend

No installation needed! Just open the frontend in a browser:

**Option A: Direct File Opening**
```bash
cd frontend
# Open index.html in your browser
# On Windows: start index.html
# On Mac: open index.html
# On Linux: xdg-open index.html
```

**Option B: Using a Local Server** (Recommended)
```bash
# Using Python 3
cd frontend
python -m http.server 8000

# OR using Node.js
npx http-server frontend -p 8000
```

Then open: `http://localhost:8000`

---

## API Endpoints

### Core Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/` | Test route - returns server status |
| POST | `/add` | Add a new student record |
| GET | `/students` | Get all students |
| GET | `/students/:id` | Get student by ID |
| PUT | `/students/:id` | Update student record |
| DELETE | `/students/:id` | Delete student record |

### Analytics Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/analytics/average` | Get average marks across all students |
| GET | `/analytics/subject/:subject` | Get all students in a subject with average |
| GET | `/analytics/top/:limit` | Get top performers (limit = number) |
| GET | `/analytics/report` | Get comprehensive subject-wise report |

### Request/Response Examples

**Add Student**
```javascript
POST /add
Body: {
  "name": "John Doe",
  "subject": "Math",
  "marks": 85
}

Response: {
  "message": "Student Added",
  "id": 1
}
```

**Get Students**
```javascript
GET /students

Response: [
  {
    "id": 1,
    "name": "John Doe",
    "subject": "Math",
    "marks": 85
  },
  ...
]
```

**Get Analytics Report**
```javascript
GET /analytics/report

Response: [
  {
    "subject": "Math",
    "student_count": 5,
    "average_marks": 85.4,
    "highest_marks": 95,
    "lowest_marks": 72
  },
  ...
]
```

---

## Usage Guide

### For Teachers/Admins

1. **Open Admin Panel**
   - Navigate to frontend application
   - Ensure you're on "Admin Panel" tab

2. **Add Student Performance**
   - Fill in: Name, Subject, Marks (0-100)
   - Click "Add Student"
   - Student appears in the table below

3. **Manage Records**
   - **Edit**: Click "Edit" button to modify marks
   - **Delete**: Click "Delete" to remove record

4. **Generate Reports**
   - Go to "Analytics & Reports" tab
   - View overall statistics
   - Filter by subject for detailed analysis
   - Generate comprehensive report
   - See top performers

### For Students

1. **View Performance**
   - Go to "Student Portal" tab
   - Enter your name
   - Click "Search"
   - View all your marks and grades

---

## Error Handling

### Common Issues

**Issue: "Cannot connect to MySQL"**
- ✅ Ensure MySQL server is running
- ✅ Verify credentials in `server.js` (host, user, password, database)
- ✅ Check database name matches

**Issue: "CORS error" in frontend**
- ✅ Ensure backend is running on `http://localhost:5000`
- ✅ Check Frontend API_URL matches backend URL

**Issue: Module not found errors**
- ✅ Run `npm install` in both backend and frontend folders
- ✅ Ensure Node.js and npm are installed

**Issue: Port 5000 already in use**
- Either close the application using port 5000
- Or modify port in `server.js` and update `API_URL` in frontend

---

## Configuration

### Backend Configuration (server.js)

Modify database connection:
```javascript
const db = mysql.createConnection({
  host: "localhost",      // MySQL host
  user: "root",          // MySQL username
  password: "2007",      // MySQL password
  database: "student_db" // Database name
});
```

Change server port:
```javascript
app.listen(5000, () => {  // Change 5000 to desired port
  console.log("Server running on port 5000");
});
```

### Frontend Configuration (index.html)

Change API URL to match backend:
```javascript
const API_URL = "http://localhost:5000"; // Modify if needed
```

---

## Grading System

Marks are automatically converted to grades:

| Marks Range | Grade | Visual |
|-------------|-------|--------|
| 90-100 | A | 🟢 |
| 80-89 | B | 🟢 |
| 70-79 | C | 🟡 |
| 60-69 | D | 🟠 |
| 0-59 | F | 🔴 |

---

## Database Schema

### students1 Table

```sql
CREATE TABLE students1 (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  subject VARCHAR(100) NOT NULL,
  marks INT NOT NULL CHECK (marks >= 0 AND marks <= 100),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

---

## Performance Optimization Tips

1. **Database Indexing**: Add indexes for frequently queried columns
   ```sql
   CREATE INDEX idx_subject ON students1(subject);
   CREATE INDEX idx_name ON students1(name);
   ```

2. **Pagination**: For large datasets, implement pagination in the API

3. **Caching**: Cache analytics results with timestamps

---

## Security Considerations

1. ✅ **Input Validation**: Marks are validated (0-100)
2. ✅ **SQL Injection Prevention**: Use parameterized queries (?)
3. ⚠️ **TODO**: Add authentication for admin access
4. ⚠️ **TODO**: Add authorization for student data
5. ⚠️ **TODO**: Encrypt sensitive data

---

## Future Enhancements

- 🔐 User authentication (Login/Register)
- 📧 Email notifications for low performance
- 📊 Advanced charts and visualizations
- 📱 Mobile app version
- 🔔 Real-time notifications
- 🎓 GPA calculation
- 📄 PDF report generation
- 💾 Data export to Excel/CSV

---

## Troubleshooting

### Frontend not loading data?
1. Check if backend is running: `http://localhost:5000/`
2. Open browser console (F12) for detailed errors
3. Verify API URL in frontend matches server

### Database errors?
1. Verify MySQL service is running
2. Check database exists: `SHOW DATABASES;`
3. Check table exists: `SHOW TABLES;`
4. Verify credentials in server.js

### Port conflicts?
```powershell
# Find process using port 5000
netstat -ano | findstr 5000

# Kill process (replace PID)
taskkill /PID <PID> /F
```

---

## Contact & Support

For issues or questions, check:
- Terminal console for backend errors
- Browser console (F12) for frontend errors
- MySQL error logs
- Verify all services are running

---

## License

This is an educational project for FSAD-P529 course.

---

**Last Updated**: April 1, 2026
**Version**: 1.0.0