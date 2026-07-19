# Student Marks Management System

[![Java](https://img.shields.io/badge/Java-JDK%2017-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white)](https://adoptium.net/)
[![MySQL](https://img.shields.io/badge/MySQL-8.0%2B-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![Maven](https://img.shields.io/badge/Maven-3.9%2B-C71A36?style=for-the-badge&logo=apache-maven&logoColor=white)](https://maven.apache.org/)
[![Tomcat](https://img.shields.io/badge/Apache%20Tomcat-10.1-F8DC75?style=for-the-badge&logo=apache-tomcat&logoColor=black)](https://tomcat.apache.org/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)](https://opensource.org/licenses/MIT)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg?style=for-the-badge)](http://makeapullrequest.com)
[![GitHub stars](https://img.shields.io/github/stars/Asmit1434/student-marks-management?style=for-the-badge)](https://github.com/Asmit1434/student-marks-management/stargazers)
[![GitHub forks](https://img.shields.io/github/forks/Asmit1434/student-marks-management?style=for-the-badge)](https://github.com/Asmit1434/student-marks-management/network/members)

<div align="center">

![Dashboard Preview](screenshot/Screenshot%202026-07-19%20183251.png)

</div>

## Overview

A full-stack web application for managing student academic records in educational institutions. Built with Java Servlets, JSP, and MySQL following the Model-DAO-Servlet-JSP (MVC) layered architecture pattern. Features 3 role-based portals (Admin, Teacher, Student), real-time AJAX operations, Chart.js dashboards, and BCrypt security.

---

## Table of Contents

- [Features](#features)
- [Tech Stack](#tech-stack)
- [Architecture](#architecture)
- [Project Structure](#project-structure)
- [Prerequisites](#prerequisites)
- [Installation](#installation)
- [Database Schema](#database-schema)
- [Demo Credentials](#demo-credentials)
- [API Endpoints](#api-endpoints)
- [AJAX Features](#ajax-features)
- [Screenshots](#screenshots)
- [Performance](#performance)
- [Contributing](#contributing)
- [License](#license)

---

## Features

### Admin Portal
- **Dashboard** with 4 summary statistic cards, animated counters, and Chart.js visualizations
- **Student Management** - Full CRUD with AJAX real-time search
- **Course Management** - Full CRUD with teacher assignment
- **Marks Management** - Full CRUD with dynamic subject loading
- **User Management** - Create/edit/delete users with role assignment
- **Feedback Management** - View/add/edit/delete all feedback
- **Analytics** - Subject-wise average marks, grade distribution, GPA distribution, top performers
- **CSV Export** - Export marks data to CSV
- **Password Change** - With current password verification

### Teacher Portal
- **Dashboard** showing assigned courses, student count, marks count
- **Mark Entry & Management** - Scoped to assigned courses only
- **Dynamic Subject Filtering** - Subjects load via AJAX based on selected course
- **Feedback** - Give feedback to students, view received feedback
- **CSV Export** - Export teacher-specific marks

### Student Portal
- **Dashboard** with personal statistics: Total Marks, Average Score, Highest Score, GPA
- **Marks View** - View all marks with grade badges and progress bars
- **Feedback** - Give feedback to teachers, view received feedback
- **CSV Export** - Export personal marks

### Cross-Cutting Features
- **Dark/Light Theme Toggle** with localStorage persistence
- **Responsive Sidebar Navigation** with mobile hamburger toggle
- **Toast Notification System** (success, error, warning, info)
- **Animated Counters** on stat cards
- **Client-Side Table Sorting** (numeric, date, text aware)
- **Client-Side Table Filtering** with debounced search
- **Date Range Filter** for marks tables
- **Exam Type Filter** for marks tables
- **Modal Dialog System** with overlay click and Escape key close
- **Custom 404 and 500 Error Pages**

---

## Tech Stack

| Category | Technology |
|----------|------------|
| **Backend** | Java JDK 17, Jakarta Servlet API 6.0 |
| **Frontend** | JSP 3.0, JSTL 3.0, HTML5, CSS3, JavaScript |
| **Database** | MySQL 8.x (InnoDB, utf8mb4_unicode_ci) |
| **Connection Pool** | HikariCP 5.1.0 |
| **Security** | BCrypt (jbcrypt 0.4) - 12 log rounds |
| **Build Tool** | Apache Maven 3.9.6 |
| **Application Server** | Apache Tomcat 10.1.20 |
| **Charts** | Chart.js 4.4.x |
| **Icons** | Bootstrap Icons 1.11.3 |
| **AJAX** | Vanilla JavaScript (ES5) |

---

## Architecture

### Model-DAO-Servlet-JSP (MVC) Pattern

```
┌─────────────────────────────────────────────────────────────────┐
│                        CLIENT (Browser)                         │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐             │
│  │   HTML/CSS  │  │ JavaScript  │  │  Chart.js   │             │
│  └─────────────┘  └─────────────┘  └─────────────┘             │
└───────────────────────────┬─────────────────────────────────────┘
                            │ HTTP Request
                            ▼
┌─────────────────────────────────────────────────────────────────┐
│                    FILTER LAYER                                  │
│  ┌─────────────────────────────────────────────────────────┐   │
│  │              AuthenticationFilter.java                  │   │
│  │         (Intercepts all requests, checks session)       │   │
│  └─────────────────────────────────────────────────────────┘   │
└───────────────────────────┬─────────────────────────────────────┘
                            │
                            ▼
┌─────────────────────────────────────────────────────────────────┐
│                  CONTROLLER LAYER (18 Servlets)                 │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐          │
│  │ LoginServlet │  │StudentServlet│  │ MarkServlet  │  ...     │
│  └──────────────┘  └──────────────┘  └──────────────┘          │
└───────────────────────────┬─────────────────────────────────────┘
                            │
                            ▼
┌─────────────────────────────────────────────────────────────────┐
│                  DATA ACCESS LAYER (7 DAOs)                     │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐          │
│  │   UserDAO    │  │ StudentDAO   │  │   MarkDAO    │  ...     │
│  │(PreparedStatement - SQL Injection Safe)                     │
│  └──────────────┘  └──────────────┘  └──────────────┘          │
└───────────────────────────┬─────────────────────────────────────┘
                            │
                            ▼
┌─────────────────────────────────────────────────────────────────┐
│                  PERSISTENCE LAYER                               │
│  ┌─────────────────────────────────────────────────────────┐   │
│  │                    MySQL 8.x                             │   │
│  │              HikariCP Connection Pool                    │   │
│  │            (Max 10 connections, min idle 2)              │   │
│  └─────────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────────┘
```

---

## Project Structure

```
Student_marks_management_system/
├── src/main/
│   ├── java/com/studentmarks/
│   │   ├── model/                          # 7 POJO classes
│   │   │   ├── User.java
│   │   │   ├── Student.java
│   │   │   ├── Teacher.java
│   │   │   ├── Course.java
│   │   │   ├── Subject.java
│   │   │   ├── Mark.java                   # Includes grade calculation
│   │   │   └── Feedback.java
│   │   ├── dao/                            # 7 DAO classes
│   │   │   ├── UserDAO.java
│   │   │   ├── StudentDAO.java
│   │   │   ├── TeacherDAO.java
│   │   │   ├── CourseDAO.java
│   │   │   ├── SubjectDAO.java
│   │   │   ├── MarkDAO.java
│   │   │   └── FeedbackDAO.java
│   │   ├── servlet/                        # 18 Servlet controllers
│   │   │   ├── LoginServlet.java
│   │   │   ├── LogoutServlet.java
│   │   │   ├── AdminDashboardServlet.java
│   │   │   ├── AdminUserServlet.java
│   │   │   ├── AdminFeedbackServlet.java
│   │   │   ├── StudentServlet.java
│   │   │   ├── CourseServlet.java
│   │   │   ├── MarkServlet.java
│   │   │   ├── TeacherDashboardServlet.java
│   │   │   ├── TeacherMarkServlet.java
│   │   │   ├── TeacherFeedbackServlet.java
│   │   │   ├── StudentDashboardServlet.java
│   │   │   ├── StudentMarksServlet.java
│   │   │   ├── StudentFeedbackServlet.java
│   │   │   ├── AnalyticsServlet.java
│   │   │   ├── ChartDataServlet.java
│   │   │   ├── CsvExportServlet.java
│   │   │   └── PasswordChangeServlet.java
│   │   ├── filter/
│   │   │   └── AuthenticationFilter.java   # @WebFilter("/*")
│   │   └── util/                           # 4 Utility classes
│   │       ├── DBConnection.java           # Auto-schema creation
│   │       ├── DBPool.java                 # HikariCP config
│   │       ├── DataInitializer.java        # Demo data seeding
│   │       └── PasswordUtil.java           # BCrypt wrapper
│   ├── resources/
│   │   ├── schema.sql                      # DDL + demo data (254 lines)
│   │   ├── setup.sql                       # DDL only
│   │   └── demo_queries.sql               # Professor demo queries
│   └── webapp/
│       ├── css/
│       │   └── style.css                   # 1,858 lines (dark/light themes)
│       ├── js/
│       │   ├── ajax.js                     # 231 lines - AJAX utilities
│       │   └── app.js                      # 339 lines - UI components
│       └── WEB-INF/
│           ├── web.xml                     # Jakarta EE 6.0 config
│           └── views/
│               ├── login.jsp
│               ├── error/404.jsp, 500.jsp
│               ├── admin/ (9 JSP files)
│               ├── teacher/ (4 JSP files)
│               └── student/ (4 JSP files)
├── pom.xml                                 # Maven build config
├── start.bat                               # Auto-build & run script
└── README.md
```

---

## Prerequisites

> **Important:** This project is designed to run on **Eclipse IDE** with Tomcat server plugin. VS Code is not recommended as it may cause deployment issues.

### Required Software

| Software | Version | Download |
|----------|---------|----------|
| **Java JDK** | 17 or higher | [Download](https://adoptium.net/) |
| **Maven** | 3.6 or higher | [Download](https://maven.apache.org/) |
| **MySQL** | 8.0 or higher | [Download](https://dev.mysql.com/downloads/mysql/) |
| **Apache Tomcat** | 10.1 or higher | [Download](https://tomcat.apache.org/) |
| **IDE** | **Eclipse** (Recommended) | [Download](https://www.eclipse.org/downloads/) |

### System Requirements

- **OS:** Windows 10/11, macOS, or Linux
- **RAM:** 4 GB minimum (8 GB recommended)
- **Disk Space:** 500 MB for dependencies
- **Port:** 8080 (Tomcat), 3306 (MySQL)

---

## Installation

### Option 1: Using start.bat (Windows - Easiest)

1. Ensure MySQL 8.0+ is installed and running on `localhost:3306`

2. Double-click `start.bat` in the project root

3. The script will automatically:
   - Start the MySQL service
   - Create the `student_marks` database
   - Build the project with Maven
   - Deploy to Tomcat
   - Start Tomcat on http://localhost:8080

4. Open browser and navigate to:
   ```
   http://localhost:8080/login
   ```

### Option 2: Using Maven (Manual)

1. **Clone the repository:**
   ```bash
   git clone https://github.com/Asmit1434/student-marks-management.git
   cd student-marks-management
   ```

2. **Set up MySQL database:**
   ```bash
   mysql -u root -p < src/main/resources/schema.sql
   ```

3. **Build the project:**
   ```bash
   mvn clean package
   ```

4. **Deploy to Tomcat:**
   ```bash
   # Copy WAR file to Tomcat's webapps folder
   cp target/student-marks-system-1.0-SNAPSHOT.war $TOMCAT_HOME/webapps/student-marks.war
   ```

5. **Start Tomcat:**
   ```bash
   $TOMCAT_HOME/bin/startup.sh    # Linux/macOS
   %TOMCAT_HOME%\bin\startup.bat  # Windows
   ```

6. **Access the application:**
   ```
   http://localhost:8080/student-marks/login
   ```

### Option 3: Using Eclipse IDE (Recommended)

> **Note:** This project is optimized for Eclipse. VS Code may cause deployment issues with JSP/Servlet projects.

1. **Import the project:**
   - Open Eclipse IDE
   - File → Import → Maven → Existing Maven Projects
   - Select project root directory
   - Wait for dependencies to download

2. **Configure Tomcat Server:**
   - Window → Preferences → Server → Runtime Environments
   - Add Apache Tomcat 10.1
   - Right-click project → Run As → Run on Server

3. **Access the application:**
   ```
   http://localhost:8080/student-marks/login
   ```

---

## Database Schema

### Tables Overview

| Table | Description | Records |
|-------|-------------|---------|
| `users` | Authentication & role management | 6 |
| `students` | Student profiles linked to users | 3 |
| `teachers` | Teacher profiles linked to users | 2 |
| `courses` | Courses assigned to teachers | 3 |
| `subjects` | Subjects belonging to courses | 6 |
| `marks` | Student scores per subject | 72 |
| `feedback` | Bidirectional feedback | 9 |

### Entity Relationship Diagram

```
┌─────────────┐     ┌─────────────┐     ┌─────────────┐
│    users    │────<│  students   │     │  teachers   │
│─────────────│     │─────────────│     │─────────────│
│ user_id (PK)│     │ student_id  │     │ teacher_id  │
│ username    │     │ user_id (FK)│     │ user_id (FK)│
│ password    │     │ enrollment  │     │ name        │
│ role        │     │ name        │     │ department  │
│ name        │     │ email       │     └──────┬──────┘
└─────────────┘     │ phone       │            │
                    └─────────────┘            │
                                               │
                    ┌─────────────┐            │
                    │  courses    │<───────────┘
                    │─────────────│
                    │ course_id   │
                    │ course_name │
                    │ teacher_id  │ (FK)
                    └──────┬──────┘
                           │
                    ┌──────┴──────┐
                    │  subjects   │
                    │─────────────│
                    │ subject_id  │
                    │ subject_name│
                    │ course_id   │ (FK)
                    │ credits     │
                    └──────┬──────┘
                           │
                    ┌──────┴──────┐     ┌─────────────┐
                    │    marks    │     │  feedback   │
                    │─────────────│     │─────────────│
                    │ mark_id     │     │ feedback_id │
                    │ student_id  │ (FK)│ from_user   │ (FK)
                    │ subject_id  │ (FK)│ to_user     │ (FK)
                    │ marks_obt.  │     │ type        │
                    │ max_marks   │     │ message     │
                    │ exam_type   │     │ rating      │
                    │ exam_date   │     │ category    │
                    └─────────────┘     └─────────────┘
```

### Grade Calculation Algorithm

| Percentage | Letter Grade | GPA |
|------------|--------------|-----|
| 90%+ | A+ | 4.0 |
| 80-89% | A | 3.5 |
| 70-79% | B+ | 3.0 |
| 60-69% | B | 2.5 |
| 50-59% | C | 2.0 |
| 40-49% | D | 1.5 |
| Below 40% | F | 0.0 |

---

## Demo Credentials

| Role | Username | Password | Access |
|------|----------|----------|--------|
| **Admin** | admin | admin123 | Full system access |
| **Teacher 1** | teacher1 | teacher123 | CS courses only |
| **Teacher 2** | teacher2 | teacher123 | Math courses only |
| **Student 1** | student1 | student123 | Own marks only |
| **Student 2** | student2 | student123 | Own marks only |
| **Student 3** | student3 | student123 | Own marks only |

---

## API Endpoints

### Authentication
| Method | URL | Description |
|--------|-----|-------------|
| GET/POST | `/login` | Login page & authentication |
| GET | `/logout` | Session invalidation |

### Admin Endpoints
| Method | URL | Description |
|--------|-----|-------------|
| GET | `/admin/dashboard` | Admin dashboard with stats |
| GET/POST | `/admin/students/*` | Student CRUD + AJAX search |
| GET/POST | `/admin/courses/*` | Course CRUD |
| GET/POST | `/admin/marks/*` | Marks CRUD + AJAX subject loading |
| GET/POST | `/admin/users/*` | User CRUD with auto-profile creation |
| GET/POST | `/admin/feedback/*` | Feedback management |
| GET | `/admin/analytics` | JSON analytics data |
| GET | `/admin/chart-data` | JSON chart data |
| GET | `/admin/marks/export` | CSV export |

### Teacher Endpoints
| Method | URL | Description |
|--------|-----|-------------|
| GET | `/teacher/dashboard` | Teacher dashboard |
| GET/POST | `/teacher/marks/*` | Teacher-scoped marks |
| GET/POST | `/teacher/feedback/*` | Teacher feedback |

### Student Endpoints
| Method | URL | Description |
|--------|-----|-------------|
| GET | `/student/dashboard` | Student dashboard |
| GET | `/student/marks/*` | Student's marks |
| GET/POST | `/student/feedback/*` | Student feedback |

---

## AJAX Features

### 1. Real-Time Student Search
- Search by name, enrollment number, or email
- Debounced input (300ms delay)
- Results displayed without page reload

### 2. Dynamic Subject Loading
- Subjects filtered by selected course
- Updates automatically on course change
- Prevents invalid subject selection

### 3. Grade Preview
- Instant grade calculation while entering marks
- Color-coded grade badges
- GPA calculation in real-time

### 4. Form Validation
- Client-side validation before submission
- Required field checks
- Numeric range validation

---

## Requirements & Step-by-Step Execution

### System Requirements
| Requirement | Details |
|-------------|---------|
| **Java** | JDK 17 or higher |
| **Maven** | 3.6 or higher |
| **MySQL** | 8.0 or higher (running on localhost:3306) |
| **Browser** | Chrome, Firefox, or Edge |
| **RAM** | 4 GB minimum (8 GB recommended) |
| **Disk Space** | 500 MB for dependencies |

### Step 1: Clone the Repository
```bash
git clone https://github.com/Asmit1434/student-marks-management.git
cd student-marks-management
```

### Step 2: Start MySQL Service
Ensure MySQL 8.0+ is installed and running on `localhost:3306`.
```bash
# Verify MySQL is running
mysql -u root -p
```

### Step 3: Build the Project
```bash
mvn clean package -DskipTests
```

### Step 4: Deploy to Tomcat
The project uses Cargo plugin to auto-deploy. Run:
```bash
mvn cargo:run
```
This will:
- Start Tomcat on port 8080
- Deploy the WAR file
- Create database tables automatically

### Step 5: Access the Application
Open browser and navigate to:
```
http://localhost:8080/login
```

### Step 6: Login with Demo Credentials
| Role | Username | Password |
|------|----------|----------|
| Admin | admin | admin123 |
| Teacher | teacher1 | teacher123 |
| Student | student1 | student123 |

### Step 7: Explore the Application
1. **Admin Dashboard** - View statistics, manage students/courses/marks
2. **Teacher Dashboard** - Enter marks, view assigned courses
3. **Student Dashboard** - View marks, feedback, GPA

---

## Screenshots

### Login Page
![Login Page](screenshot/Screenshot%202026-07-19%20183238.png)

### Admin Dashboard
![Admin Dashboard](screenshot/Screenshot%202026-07-19%20183251.png)

### Feedback Management
![Feedback Management](screenshot/Screenshot%202026-07-19%20183301.png)

### Teacher Dashboard
![Teacher Dashboard](screenshot/Screenshot%202026-07-19%20183313.png)

### Student Dashboard
![Student Dashboard](screenshot/Screenshot%202026-07-19%20183326.png)

### MySQL Database
![MySQL Database](screenshot/Screenshot%202026-07-19%20183421.png)

---

## Performance Metrics

| Metric | Value |
|--------|-------|
| Page Load Time | < 2 seconds |
| AJAX Response Time | < 500ms |
| Chart.js Rendering | < 100ms |
| HikariCP Max Connections | 10 |
| HikariCP Min Idle | 2 |
| Connection Timeout | 30 seconds |
| Idle Timeout | 600 seconds |
| Session Timeout | 30 minutes |
| BCrypt Work Factor | 12 log rounds |

---

## Code Metrics

| Component | Files | Lines |
|-----------|-------|-------|
| Java Source Files | 32 | ~3,500+ |
| JSP Views | 16 | ~2,500+ |
| CSS | 1 | 1,858 |
| JavaScript | 2 | ~570 |
| SQL Scripts | 3 | ~720 |
| **Total** | **54** | **~9,100+** |

---

## Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

**Code Style:**
- Follow Java naming conventions
- Use meaningful variable names
- Add Javadoc comments to public methods
- Keep methods under 50 lines

---

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## Author

**Asmit Singh**
- LinkedIn: [linkedin.com/in/asmit-singh-dev](https://linkedin.com/in/asmit-singh-dev)
- GitHub: [github.com/Asmit1434](https://github.com/Asmit1434)

---

## Acknowledgments

- Oracle for Java and MySQL documentation
- Apache Software Foundation for Tomcat and Maven
- Bootstrap for CSS framework inspiration
- Chart.js for data visualization
