# MySQL Database Demonstration Guide

## Student Marks Management System — Professor Demo

---

## Quick Start

### 1. Open MySQL Workbench

- Launch **MySQL Workbench** from Start Menu
- Click the **Student Marks DB** connection (or create one: `127.0.0.1:3306`, user `root`, no password)

### 2. Run the Demo Script

- **File → Open SQL Script** → navigate to `src/main/resources/demo_queries.sql`
- Click the **lightning bolt** icon (or press `Ctrl+Shift+Enter`) to execute all queries
- Results appear in the output panel below

### 3. Generate EER Diagram

- **Database → Reverse Engineer...**
- Connection: `Student Marks DB` → Next
- Password: (blank) → Next
- Schema: select `student_marks` → Next → Execute → Finish
- The visual ER diagram opens with all 7 tables and relationship lines
- **Export:** Right-click → Export → PNG/SVG/PDF for your report

---

## What to Show Your Professor

### Database Overview

| Metric | Value |
|---|---|
| MySQL Version | 8.4.9 |
| Storage Engine | InnoDB |
| Charset | utf8mb4 (full Unicode) |
| Tables | 7 |
| Foreign Keys | 8 |
| Indexes | 15 |
| Demo Records | 101 total (6+3+2+3+6+72+9) |

### Schema Design Highlights

1. **Normalized to 3NF** — Separate tables for users, students, teachers, courses, subjects, marks, feedback
2. **Role-Based Auth** — Single `users` table with `role` column (ADMIN/TEACHER/STUDENT)
3. **Referential Integrity** — 8 foreign keys with ON DELETE CASCADE/SET NULL
4. **Performance Indexes** — 15 indexes including PKs, UNIQUE, and FK lookups
5. **Bidirectional Feedback** — Self-referencing FK pattern (from_user_id → user_id, to_user_id → user_id)
6. **Cascading Deletes** — Deleting a student auto-removes their marks (no orphan records)

### Entity Relationship

```
users (central)
├── students (user_id FK) — ON DELETE SET NULL
├── teachers (user_id FK) — ON DELETE SET NULL
└── feedback (from_user_id, to_user_id FKs) — ON DELETE CASCADE

teachers
└── courses (teacher_id FK) — ON DELETE SET NULL

courses
└── subjects (course_id FK) — ON DELETE SET NULL

students ─┐
           ├── marks (student_id + subject_id FKs) — ON DELETE CASCADE
subjects ──┘
```

### Key Queries to Run

| Query | What It Shows |
|---|---|
| Section 6.5 | Complete marks report with JOINs across 4 tables |
| Section 7.1 | Average marks per student (aggregation) |
| Section 7.3 | Pass/Fail rates with conditional aggregation |
| Section 7.4 | Grade distribution (A/B/C/D/F) |
| Section 8.1 | Bidirectional feedback with user names |
| Section 9 | CASCADE delete demo (commented, run manually) |

### Live Demo Steps

1. Show `SHOW TABLES` — 7 tables
2. Run the JOIN query (Section 6.5) — demonstrates multi-table relationships
3. Run the average marks query (Section 7.1) — demonstrates aggregation
4. Show the EER diagram — visual representation of schema
5. Run the FK query (Section 3.1) — shows all constraints
6. Run the index query (Section 4) — shows performance optimization
7. **Optional:** Run the CASCADE demo (Section 9) — show referential integrity in action

---

## Demo Users

| Username | Password | Role | Name |
|---|---|---|---|
| admin | admin123 | ADMIN | System Administrator |
| teacher1 | teacher123 | TEACHER | John Smith |
| teacher2 | teacher123 | TEACHER | Sarah Johnson |
| student1 | student123 | STUDENT | Mike Wilson |
| student2 | student123 | STUDENT | Emily Davis |
| student3 | student123 | STUDENT | James Brown |

---

## Files Reference

| File | Purpose |
|---|---|
| `src/main/resources/schema.sql` | Full DDL + demo data (254 lines) |
| `src/main/resources/demo_queries.sql` | All demo queries for professor (300+ lines) |
| `src/main/java/com/studentmarks/util/DBConnection.java` | Auto-creates schema on app startup |
| `src/main/java/com/studentmarks/util/DBPool.java` | HikariCP connection pool config |

---

## Troubleshooting

| Issue | Fix |
|---|---|
| MySQL Workbench can't connect | Ensure MySQL84 service is running: `net start MySQL84` in Admin PowerShell |
| Port 3306 not listening | Start MySQL: `net start MySQL84` |
| Tables not found | Run `schema.sql` first, or start the app (auto-creates) |
| EER diagram missing FK lines | Right-click → "Place New Related Table" or re-run Reverse Engineer |
