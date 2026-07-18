# Student Marks Management System

---

## CHAPTER 1: INTRODUCTION

### 1.1 Problem Introduction

Educational institutions around the world manage vast quantities of student academic data on a daily basis. This data includes student enrollment records, course registrations, subject assignments, examination marks, grade calculations, and performance analytics. Traditionally, many institutions rely on manual record-keeping systems such as paper registers, spreadsheets, or fragmented software tools to manage this information. These approaches are inherently prone to several critical problems.

First, manual systems are highly susceptible to human error. When teachers record marks by hand or administrators update spreadsheets manually, the likelihood of data entry mistakes increases significantly. A single misplaced digit in a student's mark can alter their grade, GPA, and academic standing. Second, paper-based records are difficult to search, retrieve, and update. Administrators may spend considerable time locating a specific student's record or reconciling conflicting data entries across multiple documents. Third, manual systems lack real-time synchronization. When a teacher updates marks in one register, other stakeholders such as administrators or students are not immediately aware of the changes, leading to information asymmetry.

Furthermore, traditional systems provide limited analytical capabilities. Generating reports such as class averages, subject-wise performance distributions, or identifying top and bottom performers requires significant manual computation. This delay in analytics hinders timely academic interventions. Security is another concern; paper records can be lost, damaged, or accessed by unauthorized individuals, whereas digital systems can implement authentication, authorization, and encryption mechanisms.

The need for a centralized, web-based Student Marks Management System (SMS) is therefore evident. Such a system must provide role-based access control, real-time data updates, dynamic analytics through data visualization, and a user-friendly interface that serves administrators, teachers, and students alike.

### 1.2 Motivation

The motivation behind developing this Student Marks Management System stems from the growing demand for efficient, accessible, and secure academic data management solutions in educational institutions. Several key factors drive this project.

**Centralized Data Management:** Existing solutions often silo data across multiple tools. A student's enrollment information may exist in one system, marks in another, and course details in a third. This fragmentation creates redundancy and inconsistency. A unified system consolidates all academic data into a single database with a consistent schema, eliminating duplication and ensuring data integrity.

**Role-Based Access Control:** Different stakeholders in an educational institution require different levels of access. An administrator needs full control over all records, a teacher should only manage marks for assigned courses, and a student should only view their own performance. Implementing a robust role-based access control (RBAC) system ensures that each user can perform only their designated tasks, protecting sensitive data from unauthorized access.

**Real-Time Analytics and Visualization:** Modern educational decision-making relies on data-driven insights. Teachers need to quickly identify students who are struggling, administrators need to compare performance across courses, and students need to track their own progress over time. Integrating data visualization libraries such as Chart.js enables the presentation of complex academic data through intuitive bar charts, doughnut charts, and progress indicators that can be interpreted at a glance.

**Interactive User Experience:** Today's users expect responsive, dynamic web interfaces. Static page reloads for every action create a sluggish user experience. By leveraging AJAX (Asynchronous JavaScript and XML), the system can perform operations such as student search, dynamic subject filtering, and grade calculation in real-time without requiring full page refreshes, significantly improving usability.

**Security and Privacy:** Academic records are sensitive. The system must protect student data through secure authentication mechanisms including password hashing with BCrypt, session-based access control, and filter-based request interception to prevent unauthorized access to protected resources.

**Lightweight and Self-Hosted:** Many existing learning management systems (LMS) such as Moodle or Google Classroom are feature-heavy and often hosted on cloud platforms. This project provides a lightweight, self-hosted alternative that can be deployed on a local institution's server without reliance on third-party cloud services, giving institutions full control over their data.

### 1.3 Project Objective

The primary objective of this project is to design, develop, and deploy a full-stack web-based Student Marks Management System that addresses the limitations of traditional academic record management. The specific objectives are:

1. **Develop a Role-Based Multi-User System:** Implement three distinct user roles — Administrator, Teacher, and Student — each with a dedicated dashboard, feature set, and access privileges.

2. **Implement CRUD Operations:** Provide complete Create, Read, Update, and Delete functionality for managing students, courses, subjects, users, and marks through an intuitive web interface.

3. **Build Interactive Dashboards:** Design role-specific dashboards with summary statistics cards, data visualization charts (subject-wise averages, grade distributions, GPA distributions), and performance leaderboards.

4. **Integrate AJAX for Dynamic Functionality:** Implement asynchronous operations including real-time student search, dynamic course-to-subject filtering, and live grade calculation previews without page reloads.

5. **Ensure Data Security:** Implement secure password storage using BCrypt hashing, session-based authentication with a global filter, and role-based request interception.

6. **Provide Data Export Capabilities:** Enable CSV export functionality for marks data to support offline analysis and reporting.

7. **Implement Modern UI/UX:** Design a responsive user interface with dark/light theme support, animated counters, toast notifications, and mobile-friendly layouts.

8. **Establish a Reliable Database Schema:** Design a normalized relational database schema with six interconnected tables supporting referential integrity through foreign key constraints.

### 1.4 Scope of the Project

The scope of this project encompasses the design, development, and testing of a complete web-based Student Marks Management System. The following areas are within scope:

**In-Scope:**
- Three-role authentication system (Admin, Teacher, Student)
- Admin portal with full CRUD for students, courses, users, and marks
- Teacher portal for mark entry and management scoped to assigned courses
- Student portal for viewing personal marks, grades, and academic summary
- Dashboard analytics with Chart.js visualizations (bar charts, doughnut charts, progress bars)
- AJAX-powered real-time student search and dynamic subject filtering
- Dark/light theme toggle with localStorage persistence
- Responsive sidebar navigation with mobile toggle
- CSV export for marks data
- Password change functionality for all roles
- Custom 404 and 500 error pages
- Auto-seeding of demo data on first startup
- HikariCP connection pooling for database performance
- BCrypt password hashing for security
- Session-based authentication with global filter

**Out-of-Scope:**
- Mobile native applications (Android/iOS)
- RESTful API for external client consumption
- Multi-institution or multi-tenant support
- Email or SMS notification system
- Integration with third-party learning management systems
- Automated examination scheduling
- Plagiarism detection or academic dishonesty monitoring
- Attendance management
- Fee management or financial records
- Student admission workflow

### 1.5 Related Previous Work

Several existing systems address student data management, each with varying degrees of complexity, feature sets, and deployment models:

**Moodle** is an open-source learning management system widely adopted by educational institutions globally. It provides comprehensive features including course management, assignment submission, grading, and discussion forums. However, Moodle is a full-featured LMS with significant complexity. Its installation, configuration, and maintenance require dedicated technical expertise. For institutions that only need marks management without the overhead of a complete LMS, Moodle represents an over-engineered solution.

**Google Classroom** offers a cloud-based platform integrated with Google Workspace. It enables teachers to create courses, distribute assignments, and grade student work. While highly accessible and user-friendly, it relies entirely on Google's cloud infrastructure, raising data privacy concerns for institutions that prefer self-hosted solutions. Additionally, its grading and marks management features are relatively basic compared to dedicated systems.

**SchoolMate** and similar commercial student information systems provide comprehensive academic management including admissions, attendance, marks, and fee management. These systems are often subscription-based and hosted on vendor servers, which may not be affordable or acceptable for smaller institutions or those with strict data residency requirements.

**Custom Spreadsheet Solutions** remain common in many institutions. While spreadsheets offer flexibility, they lack the multi-user concurrency, access control, and data visualization capabilities required for effective academic data management. Spreadsheet-based systems also suffer from version control issues and are difficult to audit.

This project differentiates itself by providing a lightweight, self-hosted, open-source alternative that focuses specifically on marks management with role-based access, real-time analytics, and a modern web interface, without the complexity of a full LMS or the dependency on third-party cloud services.

### 1.6 Organisation of the Report

This report is organized into six chapters, each addressing a specific aspect of the Student Marks Management System:

**Chapter 1 (Introduction)** presents the problem statement, motivation, project objectives, scope, and a review of related previous work.

**Chapter 2 (Literature Survey)** provides a comprehensive review of web-based student information systems, the challenges of academic data management, relevant web application architecture patterns, frontend technologies including AJAX and data visualization, and a detailed review of the technology stack employed.

**Chapter 3 (System Design and Requirements)** describes the product perspective, functional and non-functional requirements, the layered system architecture, and the database schema design with six interconnected tables.

**Chapter 4 (System Methodology and Pipeline)** details the development methodology, data flow diagrams at multiple levels, and the key algorithms employed for grade calculation, authentication, and data initialization.

**Chapter 5 (Implementation and Results)** covers the development environment, user interface implementation details, key implementation patterns, and testing results demonstrating the system's functionality across all three user roles.

**Chapter 6 (Conclusion)** summarizes the project achievements and discusses potential future directions for enhancement and expansion.

---

## CHAPTER 2: LITERATURE SURVEY

### 2.1 Introduction

The evolution of information technology has profoundly transformed how educational institutions manage academic data. From the early days of paper-based ledgers to modern cloud-hosted learning management systems, the journey of student information systems reflects the broader evolution of computing itself. This chapter provides a comprehensive review of the literature relevant to web-based student marks management systems, covering the challenges inherent in academic data management, established web application architecture patterns, frontend technologies for interactive user interfaces, and the specific technology stack employed in this project.

Understanding the existing body of knowledge is essential for making informed design decisions. By examining established patterns, proven technologies, and the limitations of current solutions, this project positions itself as a purpose-built, lightweight alternative that addresses specific gaps in the existing landscape of educational data management tools.

### 2.2 The Challenges of Student Data Management

Managing student academic data in an educational institution presents several interrelated challenges that must be addressed by any effective information system.

**Data Integrity and Consistency:** Student records are interdependent. A mark record references both a student and a subject; a subject belongs to a course; a course may be assigned to a teacher. Ensuring referential integrity across these relationships requires a well-designed relational database with appropriate foreign key constraints. Without such safeguards, orphan records, duplicate entries, and inconsistent data can accumulate over time, undermining the reliability of the entire system.

**Role-Based Access Control:** Educational institutions have a natural hierarchy of data access needs. Administrators require global access to all records for management and reporting purposes. Teachers need access to marks and student data only for courses they are assigned to teach. Students should be restricted to viewing their own academic performance. Implementing fine-grained access control that enforces these distinctions without adding excessive complexity to the user experience is a significant design challenge.

**Real-Time Data Synchronization:** In multi-user environments, concurrent access to shared data creates the potential for conflicts. When a teacher updates a student's mark, the change must be immediately visible to administrators viewing reports and to the student checking their dashboard. Ensuring data consistency across concurrent sessions requires careful consideration of database transaction isolation and application-level synchronization strategies.

**Scalability and Performance:** As the number of students, courses, and marks records grows, the system must maintain acceptable response times. Queries that involve joining multiple tables — such as retrieving a student's marks with subject names and course information — can become slow without proper indexing and connection pooling strategies.

**User Experience:** Academic staff and students may have varying levels of technical proficiency. The system must be intuitive enough for first-time users while providing the efficiency that power users demand. Features such as real-time search, dynamic form filtering, and instant feedback reduce the cognitive load and improve adoption rates.

**Security:** Academic records contain personally identifiable information (PII) including student names, enrollment numbers, contact details, and academic performance. Protecting this data from unauthorized access, both from external threats and from unauthorized internal users, requires robust authentication and authorization mechanisms.

### 2.3 Review of Web Application Architecture Patterns

The design of web applications has been influenced by several established architectural patterns, each with distinct advantages and trade-offs.

**Model-View-Controller (MVC):** The MVC pattern separates an application into three interconnected components: the Model (data and business logic), the View (user interface), and the Controller (request handling and flow control). This separation of concerns promotes maintainability, testability, and parallel development. In the context of Java web applications, servlets typically serve as controllers, JSP pages as views, and POJOs (Plain Old Java Objects) as models. This project adopts a modified MVC pattern where the Model layer is further divided into entity POJOs and Data Access Objects (DAOs), creating a cleaner separation between data representation and data access logic.

**Layered Architecture:** Beyond MVC, this project employs a layered architecture with distinct tiers: the presentation layer (JSP views, CSS, JavaScript), the control layer (servlet controllers), the data access layer (DAOs), and the persistence layer (MySQL database). Each layer communicates only with its adjacent layers, creating a modular structure that simplifies debugging, testing, and future modifications.

**Model-2 Architecture:** In Java web development, the Model-2 architecture is a specific implementation of MVC where servlets act as front controllers, processing incoming HTTP requests, invoking appropriate business logic, and forwarding to JSP views for rendering. This architecture is supported natively by the Jakarta Servlet specification and is the pattern employed by this project.

**Monolithic vs. Microservices:** For small to medium-sized applications, a monolithic architecture — where all components are packaged and deployed as a single unit — offers simplicity in development, deployment, and debugging. Microservices architectures, while offering independent scaling and deployment of individual services, introduce significant complexity in inter-service communication, data consistency, and operational overhead. Given the scope and scale of a student marks management system, a monolithic architecture packaged as a single WAR file is the appropriate choice.

### 2.4 Frontend Technologies: AJAX and Data Visualization

The frontend of a web application is the primary interface through which users interact with the system. Two frontend technologies are particularly relevant to this project: AJAX for dynamic content updates and Chart.js for data visualization.

**AJAX (Asynchronous JavaScript and XML):** AJAX enables web pages to send and receive data from the server asynchronously without requiring a full page reload. This capability is fundamental to creating responsive, desktop-like experiences in web applications. The XMLHttpRequest object, supported by all modern browsers, provides the programmatic interface for making asynchronous HTTP requests from JavaScript.

In this project, AJAX is employed in several critical scenarios:
- **Real-time Student Search:** As the administrator types in a search field, AJAX requests are sent to the server with each keystroke, and matching student records are displayed dynamically without page refresh.
- **Dynamic Subject Filtering:** When a teacher or administrator selects a course, an AJAX request retrieves the subjects belonging to that course, and the subject dropdown is populated dynamically.
- **Live Grade Calculation:** As marks are entered, a grade calculation preview updates in real-time, providing immediate feedback without form submission.

**Chart.js:** Chart.js is a lightweight, open-source JavaScript library for creating interactive data visualizations using the HTML5 Canvas element. It supports a wide variety of chart types including bar charts, line charts, pie charts, doughnut charts, and radar charts. Its simple API and responsive design make it ideal for embedding analytics directly into web application dashboards.

This project utilizes Chart.js for four key visualizations on the administrator dashboard:
- **Subject-wise Average Marks Bar Chart:** Compares average performance across subjects.
- **Grade Distribution Doughnut Chart:** Shows the proportion of students receiving each letter grade.
- **GPA Distribution Bar Chart:** Displays the distribution of GPA values across the student population.
- **Top Performers Leaderboard:** Highlights the highest-achieving students with medal icons.

**CSS Custom Properties for Theming:** The project implements a dark/light theme system using CSS custom properties (variables). By defining color values as variables at the `:root` level and toggling a `data-theme` attribute on the HTML element, the entire color scheme of the application can be switched instantly. User preference is persisted in `localStorage`, ensuring the selected theme survives across browser sessions.

### 2.5 Technology Stack Review

Each technology in this project's stack was selected based on its suitability for the specific requirements of a lightweight, self-hosted web application.

| Technology | Version | Purpose | Selection Rationale |
|---|---|---|---|
| Java | 17 | Backend language | Long-term support, strong typing, mature ecosystem |
| Jakarta Servlet API | 6.0 | Web framework | Industry standard for Java web apps, Tomcat 10.1 compatible |
| Jakarta JSP | 3.0 | View templating | Server-side rendering with JSTL tag libraries |
| Jakarta JSTL | 3.0 | Template tags | Simplifies iteration, conditionals, and formatting in JSP |
| MySQL | 8.x | Database | Reliable, open-source, widely supported RDBMS |
| HikariCP | 5.1.0 | Connection pooling | High-performance JDBC connection pool, minimal overhead |
| BCrypt (jbcrypt) | 0.4 | Password hashing | Industry-standard adaptive hashing algorithm |
| Gson | 2.10.1 | JSON serialization | Lightweight JSON library for AJAX response formatting |
| Chart.js | 4.4.x | Data visualization | Simple, responsive, no dependencies |
| Maven | 3.9.6 | Build tool | Standard Java build tool with dependency management |
| Apache Tomcat | 10.1.20 | Application server | Lightweight servlet container, Jakarta EE compatible |

**Java 17** was chosen as the programming language for its strong type system, garbage collection, platform independence, and extensive standard library. Java 17 is a Long-Term Support (LTS) release, ensuring stability and continued security updates.

**Jakarta Servlet 6.0** provides the foundation for handling HTTP requests and responses. Servlets serve as controllers in the MVC architecture, processing user input, invoking DAO methods, and forwarding to appropriate JSP views.

**JSP with JSTL** enables server-side rendering of HTML pages with dynamic content. JSTL tags eliminate the need for scriptlets in JSP pages, promoting cleaner separation of presentation logic from business logic.

**MySQL 8** was selected for its reliability, performance, and support for advanced SQL features such as window functions and common table expressions. The InnoDB storage engine provides ACID transaction support and foreign key constraints essential for maintaining data integrity.

**HikariCP** is one of the fastest JDBC connection pools available. By maintaining a pool of pre-established database connections, it eliminates the overhead of creating new connections for each request, significantly improving response times under concurrent load.

**BCrypt** is an adaptive hashing function designed for password storage. Unlike simple hash functions, BCrypt includes a configurable work factor that can be increased over time as hardware capabilities improve, ensuring long-term password security.

**Maven** manages project dependencies, build configuration, and deployment through a declarative `pom.xml` configuration file. The Cargo Maven plugin automates Tomcat deployment during development.

---

## CHAPTER 3: SYSTEM DESIGN AND REQUIREMENTS

### 3.1 Product Perspective

The Student Marks Management System is a server-side web application designed to be accessed through standard web browsers. It operates within a three-tier architecture comprising the presentation tier (browser-based UI), the application tier (Java servlets and business logic), and the data tier (MySQL database).

The system serves three distinct user roles, each with a dedicated portal:

- **Administrator Portal:** Provides full control over all system entities including students, courses, users, and marks. Includes comprehensive dashboard analytics with charts, leaderboards, and summary statistics.
- **Teacher Portal:** Displays assigned courses and enables mark entry and management scoped to the teacher's assigned courses only.
- **Student Portal:** Displays personal academic statistics, marks by subject, grade distribution, and recent marks.

The application is packaged as a single WAR (Web Application Archive) file and deployed on Apache Tomcat. On first startup, the system automatically initializes the database schema and seeds demo data for immediate testing and evaluation.

```mermaid
graph TB
    subgraph "Presentation Tier"
        Browser[Web Browser]
        HTML[HTML/CSS/JavaScript]
        JSP[JSP Views]
    end

    subgraph "Application Tier"
        Filter[AuthenticationFilter]
        Servlet[Servlet Controllers]
        DAO[DAO Layer]
    end

    subgraph "Data Tier"
        HikariCP[HikariCP Connection Pool]
        MySQL[(MySQL Database)]
    end

    Browser --> HTML
    HTML -->|HTTP Request| Filter
    Filter --> Servlet
    Servlet --> DAO
    DAO --> HikariCP
    HikariCP --> MySQL
    MySQL -->|Result Set| DAO
    DAO --> Servlet
    Servlet -->|Forward/Redirect| JSP
    JSP -->|Rendered HTML| Browser
```

### 3.2 System Requirements

#### Functional Requirements

| ID | Requirement | Description |
|---|---|---|
| FR-01 | User Authentication | The system shall authenticate users via username and password with BCrypt verification |
| FR-02 | Role-Based Access | The system shall enforce role-based access control for Admin, Teacher, and Student roles |
| FR-03 | Admin Dashboard | The system shall display summary statistics, charts, and leaderboards on the admin dashboard |
| FR-04 | Student CRUD | The system shall allow administrators to create, view, edit, and delete student records |
| FR-05 | Course CRUD | The system shall allow administrators to create, view, edit, and delete course records |
| FR-06 | User Management | The system shall allow administrators to create and manage user accounts with role assignment |
| FR-07 | Marks CRUD | The system shall allow administrators and teachers to manage marks records |
| FR-08 | AJAX Student Search | The system shall support real-time student search without page reload |
| FR-09 | Dynamic Subject Filter | The system shall dynamically load subjects based on selected course |
| FR-10 | CSV Export | The system shall allow export of marks data as CSV files |
| FR-11 | Password Change | The system shall allow all users to change their password with current password verification |
| FR-12 | Teacher Dashboard | The system shall display assigned courses and mark management for teachers |
| FR-13 | Student Dashboard | The system shall display personal statistics, charts, and marks for students |
| FR-14 | Data Visualization | The system shall display subject averages, grade distributions, and GPA charts |
| FR-15 | Theme Toggle | The system shall support dark and light themes with localStorage persistence |

#### Non-Functional Requirements

| ID | Requirement | Description |
|---|---|---|
| NFR-01 | Security | Passwords shall be hashed using BCrypt; unauthenticated requests shall be redirected to login |
| NFR-02 | Performance | Database connections shall be pooled using HikariCP with a maximum of 10 connections |
| NFR-03 | Responsiveness | The UI shall be responsive and functional on mobile devices |
| NFR-04 | Usability | The interface shall use intuitive navigation, toast notifications, and animated feedback |
| NFR-05 | Data Integrity | Foreign key constraints shall enforce referential integrity across all tables |
| NFR-06 | Session Management | Session timeout shall be set to 30 minutes with automatic expiry |
| NFR-07 | Error Handling | Custom 404 and 500 error pages shall provide user-friendly error messages |
| NFR-08 | Portability | The application shall be deployable on any Jakarta EE-compatible servlet container |

### 3.3 System Architecture

The system follows a layered architecture pattern with clear separation of concerns. Each layer has a specific responsibility and communicates only with its adjacent layers.

**Presentation Layer:** Comprises JSP views rendered with JSTL tag libraries, styled with custom CSS (1,750 lines supporting dark/light themes), and enhanced with vanilla JavaScript for AJAX operations, theme toggling, table sorting, and client-side filtering.

**Control Layer:** Comprises Jakarta Servlets annotated with `@WebServlet`. Each servlet handles a specific URL path, processes incoming HTTP requests, invokes the appropriate DAO methods, and forwards to JSP views. A global `AuthenticationFilter` intercepts all requests (`/*`) and enforces authentication by redirecting unauthenticated users to the login page.

**Data Access Layer:** Comprises Data Access Objects (DAOs) that encapsulate all database interactions. Each DAO uses JDBC `PreparedStatement` to execute parameterized SQL queries, preventing SQL injection attacks. The DAOs interact with the database through the HikariCP connection pool.

**Persistence Layer:** Comprises a MySQL 8.x database with six normalized tables connected through foreign key relationships.

#### Database Schema

The database consists of six tables:

| Table | Columns | Purpose |
|---|---|---|
| `users` | user_id (PK), username (UNIQUE), password, role (CHECK: ADMIN/TEACHER/STUDENT), name | Authentication and user management |
| `students` | student_id (PK), user_id (FK), enrollment_no (UNIQUE), name, email, phone, enrollment_date | Student profile information |
| `teachers` | teacher_id (PK), user_id (FK), name, department | Teacher profile information |
| `courses` | course_id (PK), course_name, description, teacher_id (FK) | Course definitions with assigned teacher |
| `subjects` | subject_id (PK), subject_name, course_id (FK), credits | Subjects within courses |
| `marks` | mark_id (PK), student_id (FK), subject_id (FK), marks_obtained, max_marks, exam_type, exam_date | Individual examination marks |

```mermaid
erDiagram
    users ||--o{ students : "has"
    users ||--o{ teachers : "has"
    teachers ||--o{ courses : "teaches"
    courses ||--o{ subjects : "contains"
    students ||--o{ marks : "receives"
    subjects ||--o{ marks : "evaluated_by"

    users {
        int user_id PK
        varchar username UK
        varchar password
        varchar role
        varchar name
    }

    students {
        int student_id PK
        int user_id FK
        varchar enrollment_no UK
        varchar name
        varchar email
        varchar phone
        date enrollment_date
    }

    teachers {
        int teacher_id PK
        int user_id FK
        varchar name
        varchar department
    }

    courses {
        int course_id PK
        varchar course_name
        text description
        int teacher_id FK
    }

    subjects {
        int subject_id PK
        varchar subject_name
        int course_id FK
        int credits
    }

    marks {
        int mark_id PK
        int student_id FK
        int subject_id FK
        decimal marks_obtained
        decimal max_marks
        varchar exam_type
        date exam_date
    }
```

---

## CHAPTER 4: SYSTEM METHODOLOGY AND PIPELINE

### 4.1 Introduction

The development of the Student Marks Management System follows a structured methodology rooted in the Model-View-Controller (MVC) architectural pattern, adapted into a practical Model-DAO-Servlet-JSP pipeline. This methodology separates data representation (Model), data access (DAO), request handling (Servlet Controller), and user interface rendering (JSP View), ensuring modularity and maintainability.

The development lifecycle encompasses the following phases:

1. **Database Design:** Define the relational schema with normalized tables and foreign key constraints.
2. **Model Layer Implementation:** Create Java POJOs (Plain Old Java Objects) representing each database entity.
3. **DAO Layer Implementation:** Develop Data Access Objects that encapsulate JDBC operations for each model.
4. **Controller Implementation:** Build servlet controllers that process HTTP requests and orchestrate data flow.
5. **View Implementation:** Design JSP pages with JSTL tags for dynamic content rendering.
6. **Frontend Enhancement:** Implement AJAX, CSS theming, JavaScript interactivity, and Chart.js visualizations.
7. **Integration and Testing:** Verify end-to-end functionality across all user roles.
8. **Deployment:** Package as WAR and deploy on Apache Tomcat.

### 4.2 DFD (Data Flow Diagram)

#### Level 0: Context Diagram

At the highest level, the system interacts with three external entities: the Administrator, the Teacher, and the Student. All three interact with the system through a web browser via HTTP requests. The system processes these requests, performs database operations, and returns rendered HTML pages or JSON responses.

```mermaid
graph LR
    Admin[Administrator] -->|HTTP Request| System((Student Marks Management System))
    Teacher[Teacher] -->|HTTP Request| System
    Student[Student] -->|HTTP Request| System
    System -->|HTML/JSON Response| Admin
    System -->|HTML/JSON Response| Teacher
    System -->|HTML/JSON Response| Student
    System <-->|SQL Queries| DB[(MySQL Database)]
```

#### Level 1: Detailed Data Flow

The Level 1 DFD decomposes the system into its major processing functions:

```mermaid
graph TB
    User[User] -->|Login Credentials| Auth[Authentication]
    Auth -->|Session Token| Router[Request Router]
    Router --> AdminFlow[Admin Operations]
    Router --> TeacherFlow[Teacher Operations]
    Router --> StudentFlow[Student Operations]

    AdminFlow --> StudentCRUD[Student CRUD]
    AdminFlow --> CourseCRUD[Course CRUD]
    AdminFlow --> UserMgmt[User Management]
    AdminFlow --> MarksCRUD[Marks CRUD]
    AdminFlow --> Analytics[Analytics & Charts]

    TeacherFlow --> TeacherMarks[Mark Entry]
    TeacherFlow --> CourseView[View Courses]

    StudentFlow --> ViewMarks[View Marks]
    StudentFlow --> ViewDashboard[View Dashboard]

    StudentCRUD --> DAO[DAO Layer]
    CourseCRUD --> DAO
    UserMgmt --> DAO
    MarksCRUD --> DAO
    Analytics --> DAO
    TeacherMarks --> DAO
    ViewMarks --> DAO

    DAO --> DB[(MySQL Database)]
    DB -->|Query Results| DAO
    DAO -->|Processed Data| Router
    Router -->|HTML Response| User
```

#### Authentication Flow

The authentication flow is intercepted by a global filter that applies to all incoming requests:

```mermaid
flowchart TD
    A[HTTP Request] --> B{AuthenticationFilter}
    B -->|Path is /login or static resource| C[Allow Through]
    B -->|Path is protected| D{Has Valid Session?}
    D -->|Yes| C
    D -->|No| E[Redirect to /login]
    C --> F[Target Servlet/JSP]
    F --> G[Process Request]
    G --> H[Forward to JSP View]
    H --> I[Rendered HTML Response]
```

### 4.3 Algorithm Selection

#### Grade Calculation Algorithm

The system calculates letter grades based on the percentage of marks obtained relative to the maximum marks. The grade scale is:

| Percentage Range | Letter Grade |
|---|---|
| 90% and above | A+ |
| 80% – 89% | A |
| 70% – 79% | B+ |
| 60% – 69% | B |
| 50% – 59% | C |
| 40% – 49% | D |
| Below 40% | F |

The percentage is computed as: `percentage = (marks_obtained / max_marks) * 100`

This algorithm is implemented in the `Mark.java` model class, ensuring consistent grade calculation across all parts of the application.

#### GPA Computation

The Grade Point Average (GPA) is computed by mapping letter grades to grade points on a 4.0 scale and calculating the weighted average based on subject credits. The grade point mappings are:

| Grade | Grade Points |
|---|---|
| A+ | 4.0 |
| A | 4.0 |
| B+ | 3.5 |
| B | 3.0 |
| C | 2.0 |
| D | 1.0 |
| F | 0.0 |

#### Authentication Algorithm

Password verification uses the BCrypt algorithm with the following steps:

1. During user creation, the plaintext password is hashed using BCrypt with a work factor of 12 log rounds. The resulting hash includes the salt and is stored in the `password` column of the `users` table.
2. During login, the provided password is verified against the stored hash using the `BCrypt.checkpw()` method, which extracts the salt from the stored hash and recomputes the hash for comparison.
3. If the passwords match, a session is created with the user's role and ID. If not, an error message is returned.

#### Data Seeding Algorithm

On first application startup, the `DataInitializer` class checks whether the `users` table is empty. If so, it inserts the following demo data:
- 6 user accounts (1 admin, 2 teachers, 3 students) with BCrypt-hashed passwords
- 3 student profiles linked to user accounts
- 2 teacher profiles linked to user accounts
- 3 courses with assigned teachers
- 6 subjects distributed across courses
- 72 mark records (3 students × 6 subjects × 4 exam types)

This ensures the system is immediately functional for demonstration purposes.

---

## CHAPTER 5: IMPLEMENTATION AND RESULTS

### 5.1 Development Environment

The system was developed and tested using the following environment:

| Component | Specification |
|---|---|
| Operating System | Windows 10/11 |
| Java Version | JDK 17 |
| Build Tool | Apache Maven 3.9.6 |
| Application Server | Apache Tomcat 10.1.20 (via Cargo Maven plugin) |
| Database | MySQL 8.x |
| IDE | Visual Studio Code / IntelliJ IDEA |
| Browser | Google Chrome, Mozilla Firefox |

The Maven build system compiles Java sources, processes web resources, and packages the application into a WAR file. The Cargo Maven plugin automates Tomcat deployment during development, allowing rapid iteration cycles.

### 5.2 User Interface (UI) Implementation

The user interface is designed with a focus on usability, consistency, and modern aesthetics across all three portals.

**Login Page:** The login page presents a clean, centered form with username and password fields. Quick-access demo buttons allow instant login as Admin, Teacher, or Student for evaluation purposes. The background features a subtle gradient with the application title and description.

**Admin Dashboard:** The administrator dashboard is the most feature-rich interface, comprising:
- Four summary statistic cards (Total Students, Total Courses, Total Teachers, Total Marks) with animated counters
- Subject-wise Average Marks horizontal bar chart
- Grade Distribution doughnut chart
- GPA Distribution vertical bar chart
- Top Performers leaderboard with numbered medal icons (gold, silver, bronze)
- Overall Performance percentage with a gradient progress bar
- Quick Action buttons for navigating to student, course, marks, and user management

**Teacher Dashboard:** The teacher dashboard displays assigned courses as cards with course name, description, and subject count. A summary section shows total courses and total subjects.

**Student Dashboard:** The student dashboard shows personal academic statistics including Total Marks, Average Score, Highest Score, Subjects Enrolled, and GPA. It includes a Marks by Subject bar chart, a Grade Distribution doughnut chart, and a Recent Marks table.

**Responsive Sidebar:** All dashboards share a collapsible sidebar navigation with icons, supporting both desktop and mobile views. A hamburger menu toggle on mobile devices slides the sidebar in and out.

**Dark/Light Theme:** The entire application supports two visual themes controlled by a toggle switch in the sidebar. Theme preference is stored in `localStorage` and restored on subsequent visits. The theming system uses CSS custom properties defined at the `:root` level, enabling instant theme switching without page reload.

### 5.3 Implementation Details

**Connection Pooling:** The `DBPool.java` utility class configures a HikariCP connection pool with the following settings: maximum pool size of 10 connections, minimum idle connections of 5, connection timeout of 30 seconds, and idle timeout of 600 seconds. This ensures efficient database connection management under concurrent load.

**Global Authentication Filter:** The `AuthenticationFilter` is annotated with `@WebFilter("/*")` to intercept all incoming requests. It explicitly allows access to the `/login` path and static resources (CSS, JS, images) while blocking all other requests from unauthenticated users. Session validity is checked by retrieving the `user` attribute from the HTTP session.

**AJAX Implementation:** AJAX operations are implemented using the native `XMLHttpRequest` API, wrapped in a utility function in `ajax.js`. The student search endpoint returns JSON-serialized student lists that are dynamically rendered as rows in the student table. The subject filter endpoint accepts a course ID parameter and returns the matching subjects for dropdown population.

**Auto Data Seeding:** The `DataInitializer` class is invoked during the login process on the first application startup. It checks table emptiness and inserts comprehensive demo data including users, students, teachers, courses, subjects, and marks, ensuring the system is immediately demonstrable.

**CSV Export:** The `CsvExportServlet` generates comma-separated value files with appropriate `Content-Disposition` and `Content-Type` headers, enabling browser-based file downloads for marks data.

### 5.4 Testing and Results

#### Test Credentials

| Role | Username | Password |
|---|---|---|
| Admin | admin | admin123 |
| Teacher | teacher1 | teacher123 |
| Student | student1 | student123 |

#### Functional Testing Results

| Test Case | Expected Result | Actual Result | Status |
|---|---|---|---|
| Admin login with valid credentials | Redirect to admin dashboard | Dashboard displayed with stats and charts | Pass |
| Teacher login with valid credentials | Redirect to teacher dashboard | Assigned courses displayed | Pass |
| Student login with valid credentials | Redirect to student dashboard | Personal stats and marks displayed | Pass |
| Login with invalid credentials | Error message displayed | "Invalid username or password" shown | Pass |
| Unauthenticated access to protected page | Redirect to login | Redirected to /login | Pass |
| Admin adds new student | Student appears in list | New student record created and listed | Pass |
| Admin edits student record | Changes reflected | Updated data saved and displayed | Pass |
| Admin deletes student | Student removed from list | Record deleted, list refreshed | Pass |
| Admin adds new mark | Mark appears in marks list | Mark record created with correct grade | Pass |
| AJAX student search | Real-time filtered results | Results update as user types | Pass |
| Dynamic subject filtering | Subjects match selected course | Correct subjects loaded via AJAX | Pass |
| CSV export | File downloads | CSV file with correct data generated | Pass |
| Theme toggle | UI switches between dark and light | Theme changes instantly, persists on reload | Pass |
| Password change | Password updated | New password works for subsequent login | Pass |
| Grade calculation | Correct letter grade | A+ for 90%+, A for 80%+, etc. | Pass |
| Chart rendering | Charts display correct data | All four admin charts render properly | Pass |
| Mobile responsive layout | Sidebar collapses, content adapts | Responsive design works on mobile | Pass |
| Custom 404 error page | User-friendly error page | Custom 404 page displayed | Pass |
| Custom 500 error page | User-friendly error page | Custom 500 page displayed | Pass |

#### Performance Observations

- **Page Load Time:** Initial page load completes in under 2 seconds on a local development environment.
- **AJAX Response Time:** Search and filter operations return results in under 500 milliseconds.
- **Chart Rendering:** Chart.js visualizations render within 100 milliseconds of data availability.
- **Concurrent Users:** The HikariCP connection pool successfully handles up to 10 concurrent database connections without degradation.

---

## CHAPTER 6: CONCLUSION

### 6.1 Conclusion

This project successfully designed, developed, and deployed a comprehensive web-based Student Marks Management System that addresses the fundamental challenges of academic data management in educational institutions. The system provides a unified platform where administrators, teachers, and students can perform their respective roles through dedicated, purpose-built portals.

The key achievements of this project include:

**Role-Based Access Control:** The system enforces strict access boundaries between administrators, teachers, and students, ensuring that each user can only access data and perform actions appropriate to their role. The global `AuthenticationFilter` provides a robust security layer that prevents unauthorized access to protected resources.

**Interactive Data Visualization:** By integrating Chart.js, the system transforms raw academic data into intuitive visual representations including subject-wise average marks, grade distributions, and GPA distributions. These visualizations enable administrators to quickly identify trends, outliers, and areas requiring attention.

**Dynamic User Experience:** The implementation of AJAX-powered operations eliminates the friction of full page reloads for common tasks such as student search, subject filtering, and grade calculation. This creates a responsive, desktop-like experience within a web browser.

**Modern and Accessible Interface:** The dark/light theme system, responsive sidebar navigation, animated counters, and toast notifications create a polished user experience that is both visually appealing and functionally efficient across desktop and mobile devices.

**Reliable Data Management:** The normalized database schema with foreign key constraints, BCrypt password hashing, and HikariCP connection pooling ensures that data integrity, security, and performance are maintained at production-quality standards.

**Immediate Deployability:** The auto-seeding of demo data on first startup means the system is immediately functional upon deployment, enabling rapid evaluation and demonstration.

In summary, this project demonstrates that a well-designed, lightweight web application can effectively serve as a student marks management solution without the complexity and overhead of full-featured learning management systems. The modular architecture, clean code separation, and comprehensive feature set make it a solid foundation for further development and customization.

### 6.2 Future Directions

While the current system fulfills its core objectives, several enhancements could expand its capabilities and reach:

**Migration to Spring Boot:** Transitioning from raw Jakarta Servlets to the Spring Boot framework would provide built-in dependency injection, declarative transaction management, and auto-configuration, reducing boilerplate code and improving maintainability.

**RESTful API Development:** Exposing a RESTful API would enable integration with external systems such as mobile applications, third-party analytics tools, or institutional data warehouses. This would transform the system from a standalone application into a platform.

**Email and SMS Notifications:** Implementing automated notifications for grade publication, low-score alerts, or account creation events would improve communication between the institution, teachers, and students.

**Progressive Web App (PWA):** Converting the frontend to a PWA would enable offline access, push notifications, and installation on mobile home screens, providing a native app-like experience without the need for app store distribution.

**Multi-Institution Support:** Extending the system to support multiple institutions with data isolation would enable deployment as a shared service across departments or affiliated colleges.

**Bulk Import/Export:** Adding support for Excel file import and export would streamline the process of managing large volumes of marks data, particularly during examination periods.

**Audit Logging:** Implementing comprehensive audit trails for all data modifications would enhance accountability and compliance with data protection regulations.

**Advanced Analytics:** Incorporating predictive analytics using machine learning techniques could enable early identification of at-risk students based on historical performance patterns.

These enhancements would progressively evolve the system from a focused marks management tool into a comprehensive academic performance analytics platform, while preserving the lightweight, self-hosted philosophy that defines the current design.

---

## REFERENCES

1. Oracle. "The Java Tutorials: Servlets." Oracle Corporation, 2024. https://docs.oracle.com/en/java/javase/17/docs/api/

2. Eclipse Foundation. "Jakarta Servlet 6.0 Specification." Jakarta EE, 2023. https://jakarta.ee/specifications/servlet/6.0/

3. Eclipse Foundation. "Jakarta Server Pages 3.0 Specification." Jakarta EE, 2023. https://jakarta.ee/specifications/pages/3.0/

4. Eclipse Foundation. "Jakarta Standard Tag Library 3.0 Specification." Jakarta EE, 2023. https://jakarta.ee/specifications/tags/3.0/

5. Oracle. "MySQL 8.0 Reference Manual." Oracle Corporation, 2024. https://dev.mysql.com/doc/refman/8.0/en/

6. Brett Wooldridge. "HikariCP: High Speed JDBC Connection Pool." GitHub, 2024. https://github.com/brettwooldridge/HikariCP

7. Damien Miller. "BCrypt: A Library to Help You Hash Passwords." OpenBSD Project, 2024. https://www.openbsd.org/bcrypt.html

8. Google. "Gson: A Java Serialization/Deserialization Library." Google GitHub, 2024. https://github.com/google/gson

9. Chart.js Contributors. "Chart.js: Simple yet flexible JavaScript charting." Chart.js, 2024. https://www.chartjs.org/

10. Apache Software Foundation. "Apache Maven Project." Apache Software Foundation, 2024. https://maven.apache.org/

11. Apache Software Foundation. "Apache Tomcat 10.1 Documentation." Apache Software Foundation, 2024. https://tomcat.apache.org/tomcat-10.1-doc/

12. Gamma, E., Helm, R., Johnson, R., and Vlissides, J. "Design Patterns: Elements of Reusable Object-Oriented Software." Addison-Wesley, 1994.

13. Fielding, R. T. "Architectural Styles and the Design of Network-based Software Architectures." Doctoral dissertation, University of California, Irvine, 2000.

14. Sommerville, I. "Software Engineering." 10th Edition, Pearson, 2015.

15. Pressman, R. S. "Software Engineering: A Practitioner's Approach." 8th Edition, McGraw-Hill, 2014.
