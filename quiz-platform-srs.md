# Software Requirements Specification (SRS)
## Online Quiz Platform for Aptitude Assessment

**Project Name:** Online Quiz Platform  
**Version:** 1.0  
**Date:** August 2025  
**Document Type:** Software Requirements Specification  

---

## Table of Contents

1. [Introduction](#1-introduction)
2. [Overall Description](#2-overall-description)
3. [System Features](#3-system-features)
4. [External Interface Requirements](#4-external-interface-requirements)
5. [Non-Functional Requirements](#5-non-functional-requirements)
6. [System Architecture](#6-system-architecture)
7. [Database Design](#7-database-design)
8. [Implementation Details](#8-implementation-details)
9. [Testing Requirements](#9-testing-requirements)
10. [Appendices](#10-appendices)

---

## 1. Introduction

### 1.1 Purpose
This Software Requirements Specification (SRS) document describes the requirements for an Online Quiz Platform designed for college students to practice aptitude questions. The system allows users to take customized quizzes based on topic selection and provides immediate feedback with solutions.

### 1.2 Document Scope
This document covers the complete functional and non-functional requirements for the quiz platform, including user management, quiz generation, result tracking, and administrative features.

### 1.3 Intended Audience
- Development Team
- Project Managers
- Quality Assurance Team
- College Administrators
- End Users (Students)

### 1.4 References
- Spring Boot Documentation
- MySQL Documentation
- Bootstrap Framework
- IEEE 830-1998 Standard

---

## 2. Overall Description

### 2.1 Product Perspective
The Online Quiz Platform is a web-based application that provides:
- Secure user registration and authentication
- Dynamic quiz generation from question banks
- Real-time scoring and feedback
- Performance tracking and analytics
- Administrative question management

### 2.2 Product Functions
- **User Management:** Registration, login, profile management
- **Quiz Engine:** Topic-based question selection, timer functionality, scoring
- **Result System:** Immediate feedback, solution display, performance history
- **Admin Panel:** Question management, category administration, user oversight

### 2.3 User Classes
- **Students:** Primary users who take quizzes and view results
- **Administrators:** Manage questions, categories, and system configuration

### 2.4 Operating Environment
- **Client Side:** Modern web browsers (Chrome, Firefox, Safari, Edge)
- **Server Side:** Java 11+, Spring Boot 2.7+, MySQL 8.0
- **Deployment:** Standalone JAR with embedded Tomcat server

---

## 3. System Features

### 3.1 User Registration and Authentication

#### 3.1.1 Feature Description
Secure user account creation and login system with password encryption.

#### 3.1.2 Functional Requirements
- **REQ-001:** System shall allow new users to register with username, email, and password
- **REQ-002:** System shall validate unique username and email addresses
- **REQ-003:** System shall encrypt passwords using BCrypt algorithm
- **REQ-004:** System shall authenticate users with username/password combination
- **REQ-005:** System shall maintain user sessions for authenticated users
- **REQ-006:** System shall provide logout functionality

### 3.2 Quiz Generation System

#### 3.2.1 Feature Description
Dynamic quiz creation based on user-selected topics and question count.

#### 3.2.2 Functional Requirements
- **REQ-007:** System shall display available quiz categories
- **REQ-008:** System shall allow users to select number of questions (5, 10, 15)
- **REQ-009:** System shall randomly select questions from chosen category
- **REQ-010:** System shall present questions with multiple-choice options
- **REQ-011:** System shall implement timer functionality for each quiz session
- **REQ-012:** System shall prevent question repetition within same quiz session

### 3.3 Result Management

#### 3.3.1 Feature Description
Immediate scoring, feedback, and performance tracking system.

#### 3.3.2 Functional Requirements
- **REQ-013:** System shall calculate and display quiz scores immediately
- **REQ-014:** System shall show correct answers and explanations
- **REQ-015:** System shall store quiz results for registered users
- **REQ-016:** System shall display quiz history with timestamps
- **REQ-017:** System shall calculate percentage scores and performance analytics

### 3.4 Administrative Functions

#### 3.4.1 Feature Description
Admin panel for content management and system administration.

#### 3.4.2 Functional Requirements
- **REQ-018:** System shall provide admin login functionality
- **REQ-019:** System shall allow admins to add new questions
- **REQ-020:** System shall allow admins to edit existing questions
- **REQ-021:** System shall allow admins to manage quiz categories
- **REQ-022:** System shall provide question validation and review features

---

## 4. External Interface Requirements

### 4.1 User Interfaces
- **Registration Form:** Username, email, password fields with validation
- **Login Page:** Username/password authentication form
- **Dashboard:** Quiz category selection and user statistics
- **Quiz Interface:** Question display with radio button options
- **Results Page:** Score display with answer review functionality
- **Admin Panel:** Question management interface with CRUD operations

### 4.2 Hardware Interfaces
- **Server Hardware:** Minimum 2GB RAM, 1GB storage space
- **Client Hardware:** Standard web browser capabilities

### 4.3 Software Interfaces
- **Database:** MySQL 8.0 for data persistence
- **Web Server:** Embedded Tomcat server
- **Framework:** Spring Boot for application structure
- **Frontend:** HTML5, CSS3, Bootstrap for responsive design

---

## 5. Non-Functional Requirements

### 5.1 Performance Requirements
- **Response Time:** Maximum 3 seconds for page loads
- **Throughput:** Support 50 concurrent users
- **Database Queries:** Sub-second response for question retrieval

### 5.2 Security Requirements
- **Password Security:** BCrypt encryption with salt rounds
- **Session Management:** Secure session handling with timeout
- **Input Validation:** SQL injection and XSS protection

### 5.3 Reliability Requirements
- **Availability:** 99% uptime during business hours
- **Data Integrity:** Consistent quiz scores and user data
- **Error Handling:** Graceful error recovery and user feedback

### 5.4 Usability Requirements
- **Responsive Design:** Compatible with desktop and tablet devices
- **Intuitive Interface:** Minimal learning curve for users
- **Accessibility:** Basic web accessibility compliance

---

## 6. System Architecture

### 6.1 Technology Stack
```
Frontend Layer:
├── HTML5 (Structure)
├── CSS3 + Bootstrap (Styling)
└── Thymeleaf (Template Engine)

Backend Layer:
├── Java 11+ (Programming Language)
├── Spring Boot 2.7+ (Framework)
├── Spring MVC (Web Layer)
├── Spring Data JPA (Data Access)
└── Spring Security (Authentication)

Database Layer:
├── MySQL 8.0 (Primary Database)
└── HikariCP (Connection Pooling)

Build & Deployment:
├── Maven (Build Tool)
├── Embedded Tomcat (Application Server)
└── JAR Packaging (Deployment)
```

### 6.2 Application Architecture
```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   Presentation  │    │    Business     │    │      Data       │
│     Layer       │◄──►│     Layer       │◄──►│     Layer       │
│                 │    │                 │    │                 │
│ Controllers     │    │   Services      │    │  Repositories   │
│ Templates       │    │   Models        │    │  Entities       │
│ Static Assets   │    │   Validators    │    │  Database       │
└─────────────────┘    └─────────────────┘    └─────────────────┘
```

---

## 7. Database Design

### 7.1 Entity Relationship Diagram
```
┌─────────────┐         ┌──────────────┐         ┌─────────────┐
│    Users    │         │ Categories   │         │  Questions  │
├─────────────┤         ├──────────────┤         ├─────────────┤
│ id (PK)     │         │ id (PK)      │      ┌─►│ id (PK)     │
│ username    │         │ name         │      │  │ category_id │
│ password    │         │ description  │◄─────┘  │ question_   │
│ email       │         └──────────────┘         │   text      │
│ created_at  │                │                 │ option_a    │
└─────────────┘                │                 │ option_b    │
       │                       │                 │ option_c    │
       │                       │                 │ option_d    │
       │                       │                 │ correct_    │
       │                       │                 │   answer    │
       ▼                       │                 └─────────────┘
┌─────────────┐                │                        │
│ Quiz Results│                │                        │
├─────────────┤                │                        │
│ id (PK)     │                │                        │
│ user_id (FK)│◄───────────────┘                        │
│ category_   │◄─────────────────────────────────────────┘
│   name      │
│ total_      │
│   questions │
│ correct_    │
│   answers   │
│ score_      │
│   percentage│
│ completed_at│
└─────────────┘
```

### 7.2 Table Specifications

#### Users Table
```sql
CREATE TABLE users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

#### Categories Table
```sql
CREATE TABLE categories (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT
);
```

#### Questions Table
```sql
CREATE TABLE questions (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    category_id BIGINT NOT NULL,
    question_text TEXT NOT NULL,
    option_a VARCHAR(255) NOT NULL,
    option_b VARCHAR(255) NOT NULL,
    option_c VARCHAR(255) NOT NULL,
    option_d VARCHAR(255) NOT NULL,
    correct_answer ENUM('A', 'B', 'C', 'D') NOT NULL,
    FOREIGN KEY (category_id) REFERENCES categories(id)
);
```

#### Quiz Results Table
```sql
CREATE TABLE quiz_results (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    category_name VARCHAR(100),
    total_questions INT,
    correct_answers INT,
    score_percentage DECIMAL(5,2),
    completed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);
```

---

## 8. Implementation Details

### 8.1 Project Structure
```
src/main/java/com/quizapp/
├── QuizAppApplication.java (Main Class)
├── config/
│   └── SecurityConfig.java
├── controller/
│   ├── AuthController.java
│   ├── QuizController.java
│   └── AdminController.java
├── model/
│   ├── User.java
│   ├── Category.java
│   ├── Question.java
│   └── QuizResult.java
├── repository/
│   ├── UserRepository.java
│   ├── CategoryRepository.java
│   ├── QuestionRepository.java
│   └── QuizResultRepository.java
└── service/
    ├── UserService.java
    ├── QuizService.java
    └── AdminService.java
```

### 8.2 Key Configuration Files

#### application.properties
```properties
# Database Configuration
spring.datasource.url=jdbc:mysql://localhost:3306/quiz_app
spring.datasource.username=root
spring.datasource.password=yourpassword
spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver

# JPA Configuration
spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true
spring.jpa.database-platform=org.hibernate.dialect.MySQL8Dialect

# Server Configuration
server.port=8080
server.servlet.context-path=/quiz-app

# Thymeleaf Configuration
spring.thymeleaf.cache=false
```

#### pom.xml Dependencies
```xml
<dependencies>
    <dependency>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-starter-web</artifactId>
    </dependency>
    <dependency>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-starter-data-jpa</artifactId>
    </dependency>
    <dependency>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-starter-security</artifactId>
    </dependency>
    <dependency>
        <groupId>mysql</groupId>
        <artifactId>mysql-connector-java</artifactId>
        <scope>runtime</scope>
    </dependency>
    <dependency>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-starter-thymeleaf</artifactId>
    </dependency>
</dependencies>
```

---

## 9. Testing Requirements

### 9.1 Unit Testing
- **Service Layer Testing:** Test business logic and data validation
- **Repository Testing:** Test database operations and queries
- **Controller Testing:** Test HTTP endpoints and request handling

### 9.2 Integration Testing
- **Database Integration:** Test entity relationships and transactions
- **Security Testing:** Verify authentication and authorization
- **End-to-End Testing:** Complete user workflows

### 9.3 Test Cases
1. **User Registration Test:** Valid/invalid registration scenarios
2. **Authentication Test:** Login success/failure scenarios
3. **Quiz Generation Test:** Proper question selection and randomization
4. **Scoring Test:** Correct calculation and storage of results
5. **Admin Functionality Test:** Question CRUD operations

---

## 10. Appendices

### 10.1 Sample Data

#### Categories
```sql
INSERT INTO categories (name, description) VALUES 
('Quantitative Aptitude', 'Mathematical and numerical problems'),
('Logical Reasoning', 'Logic and analytical thinking questions'),
('Verbal Ability', 'Language and communication skills'),
('General Knowledge', 'Current affairs and general awareness');
```

#### Sample Questions
```sql
INSERT INTO questions (category_id, question_text, option_a, option_b, option_c, option_d, correct_answer) VALUES 
(1, 'What is 15% of 200?', '25', '30', '35', '40', 'B'),
(1, 'If a train travels 60 km in 45 minutes, what is its speed in km/hr?', '75', '80', '85', '90', 'B'),
(2, 'Complete the series: 2, 6, 12, 20, ?', '30', '32', '28', '24', 'A');
```

### 10.2 Glossary
- **BCrypt:** Password hashing algorithm
- **JPA:** Java Persistence API
- **MVC:** Model-View-Controller pattern
- **CRUD:** Create, Read, Update, Delete operations
- **REST:** Representational State Transfer

### 10.3 Revision History
| Version | Date | Changes | Author |
|---------|------|---------|--------|
| 1.0 | Aug 2025 | Initial document creation | Development Team |

---

**Document Status:** Final  
**Next Review Date:** September 2025  
**Approval:** Pending stakeholder review