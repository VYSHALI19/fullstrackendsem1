# ⚡ Quick Start - 3 Minutes

## Step 1️⃣: Create Users Table in MySQL
Copy and run this in MySQL Workbench or MySQL CLI:
```sql
CREATE TABLE IF NOT EXISTS `users` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `name` VARCHAR(255) NOT NULL,
  `email` VARCHAR(255) NOT NULL UNIQUE,
  `password` VARCHAR(255) NOT NULL,
  `role` ENUM('student', 'teacher') NOT NULL
);
```

## Step 2️⃣: Add Test Users
```sql
INSERT INTO users (name, email, password, role) VALUES
('Student User', 'student@test.com', 'password123', 'student'),
('Teacher User', 'teacher@test.com', 'password123', 'teacher');
```

## Step 3️⃣: Start Backend
```bash
cd backend
npm start
```
Server will run on http://localhost:5000 ✅

## Step 4️⃣: Start Frontend (New Terminal)
```bash
cd frontend
npm run dev
```
Open http://localhost:3001 in your browser 🌐

## Step 5️⃣: Login!
Choose one:
- **Student**: student@test.com / password123
- **Teacher**: teacher@test.com / password123

---

## 🎉 That's It!
You now have:
✅ Login page with teacher & student portals
✅ Create account functionality  
✅ Working analytics & reports
✅ Fully functional student management system

Enjoy! 🚀
