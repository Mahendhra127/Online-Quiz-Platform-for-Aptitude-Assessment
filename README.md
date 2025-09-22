# QuizMaster - Online Aptitude Assessment Platform


## 📋 Project Overview

QuizMaster is a comprehensive web-based quiz platform designed for college students to practice aptitude questions. The platform provides a secure, user-friendly environment for taking quizzes, tracking performance, and managing educational content.

### 🎯 Key Features
- **User Authentication**: Secure registration and login with password encryption
- **Dynamic Quiz Generation**: Randomized questions from categorized question banks
- **Real-time Scoring**: Instant feedback with detailed explanations
- **Performance Analytics**: Track progress and view detailed statistics
- **Admin Panel**: Complete content management system for questions and categories
- **Responsive Design**: Works seamlessly on desktop, tablet, and mobile devices

---

## 🛠️ Technology Stack

### Backend
- **Java 11+**: Core programming language
- **Spring Boot 2.7.14**: Application framework
- **Spring Security**: Authentication and authorization
- **Spring Data JPA**: Database operations
- **MySQL 8.0**: Primary database
- **BCrypt**: Password encryption
- **Maven**: Build and dependency management

### Frontend
- **HTML5**: Page structure
- **CSS3 + Bootstrap 5**: Styling and responsive design
- **JavaScript**: Client-side interactions
- **Thymeleaf**: Server-side templating

### Architecture
- **MVC Pattern**: Model-View-Controller architecture
- **Repository Pattern**: Data access abstraction
- **Service Layer**: Business logic separation
- **RESTful Design**: Clean API endpoints

---

## 📁 Complete Project Structure

```
online-quiz-platform/
├── README.md
├── pom.xml
├── src/
│   ├── main/
│   │   ├── java/com/quizapp/
│   │   │   ├── QuizAppApplication.java
│   │   │   ├── config/
│   │   │   │   └── SecurityConfig.java
│   │   │   ├── controller/
│   │   │   │   ├── HomeController.java
│   │   │   │   ├── AuthController.java
│   │   │   │   ├── QuizController.java
│   │   │   │   └── AdminController.java
│   │   │   ├── model/
│   │   │   │   ├── User.java
│   │   │   │   ├── Category.java
│   │   │   │   ├── Question.java
│   │   │   │   └── QuizResult.java
│   │   │   ├── repository/
│   │   │   │   ├── UserRepository.java
│   │   │   │   ├── CategoryRepository.java
│   │   │   │   ├── QuestionRepository.java
│   │   │   │   └── QuizResultRepository.java
│   │   │   ├── service/
│   │   │   │   ├── UserService.java
│   │   │   │   ├── QuizService.java
│   │   │   │   └── AdminService.java
│   │   │   └── exception/
│   │   │       └── CustomExceptions.java
│   │   └── resources/
│   │       ├── application.properties
│   │       ├── static/
│   │       │   ├── css/
│   │       │   ├── js/
│   │       │   └── images/
│   │       └── templates/
│   │           ├── auth/
│   │           │   ├── login.html
│   │           │   └── register.html
│   │           ├── quiz/
│   │           │   ├── quiz-setup.html
│   │           │   ├── take-quiz.html
│   │           │   ├── quiz-result.html
│   │           │   └── quiz-history.html
│   │           ├── admin/
│   │           │   ├── dashboard.html
│   │           │   ├── questions.html
│   │           │   └── add-question.html
│   │           └── dashboard.html
│   └── test/
│       └── java/com/quizapp/
│           └── QuizAppApplicationTests.java
├── docs/
│   ├── sample-data.sql
│   ├── database-schema.sql
│   └── deployment-guide.md
└── screenshots/
    ├── login-page.png
    ├── dashboard.png
    └── quiz-interface.png
```

---

## 🚀 Quick Start Guide

### Prerequisites Installation

#### 1. Install Java 11 or Higher
**Windows:**
1. Download from [AdoptOpenJDK](https://adoptopenjdk.net/)
2. Run installer and follow wizard
3. Verify: Open Command Prompt and run `java -version`

**macOS:**
```bash
# Using Homebrew
brew install openjdk@11
```

**Linux (Ubuntu/Debian):**
```bash
sudo apt update
sudo apt install openjdk-11-jdk
```

#### 2. Install MySQL 8.0
**Windows:**
1. Download from [MySQL Official Site](https://dev.mysql.com/downloads/)
2. Run installer and set root password
3. Start MySQL service

**macOS:**
```bash
brew install mysql
brew services start mysql
```

**Linux:**
```bash
sudo apt update
sudo apt install mysql-server
sudo mysql_secure_installation
```

#### 3. Install IntelliJ IDEA (Recommended IDE)
1. Download [IntelliJ IDEA Community Edition](https://www.jetbrains.com/idea/download/)
2. Install and launch
3. Install required plugins (Spring Boot, Thymeleaf)

### Database Setup

#### Step 1: Create Database
```sql
-- Connect to MySQL as root
mysql -u root -p

-- Create database
CREATE DATABASE quiz_app;

-- Create user for application
CREATE USER 'quiz_user'@'localhost' IDENTIFIED BY 'quiz_password';
GRANT ALL PRIVILEGES ON quiz_app.* TO 'quiz_user'@'localhost';
FLUSH PRIVILEGES;

-- Switch to quiz database
USE quiz_app;
```

#### Step 2: Verify Database Connection
```sql
-- Test connection
SHOW DATABASES;
SELECT USER();
```

### Project Setup

#### Step 1: Create Project Directory
```bash
mkdir online-quiz-platform
cd online-quiz-platform
```

#### Step 2: Copy All Project Files
Copy all the files provided below into their respective directories according to the project structure.

#### Step 3: Import into IntelliJ IDEA
1. Open IntelliJ IDEA
2. File → Open
3. Select the `online-quiz-platform` folder
4. Choose "Open as Maven Project"
5. Wait for dependencies to download

#### Step 4: Configure Database Connection
Edit `src/main/resources/application.properties`:
```properties
# Update these if your MySQL credentials are different
spring.datasource.username=quiz_user
spring.datasource.password=quiz_password
```

#### Step 5: Run the Application
1. In IntelliJ: Right-click `QuizAppApplication.java` → Run
2. Or use Maven: `./mvnw spring-boot:run`
3. Or command line: `mvn spring-boot:run`

#### Step 6: Access the Application
- Open browser and go to: `http://localhost:8080`
- You should see the login page

### First Time Setup

#### Create Admin User
```sql
-- Connect to MySQL and use quiz_app database
USE quiz_app;

-- Insert admin user (password: admin123)
INSERT INTO users (username, password, email, first_name, last_name, is_admin, is_active, created_at) 
VALUES ('admin', '$2a$12$LQv3c1yqBw3fXvjqKr0xJeH6VPa8k3x1bZa9w9yD8GxQ2VJ8Kg6gO', 'admin@quiz.com', 'Admin', 'User', true, true, NOW());

-- Insert test student (password: password123)
INSERT INTO users (username, password, email, first_name, last_name, is_admin, is_active, created_at) 
VALUES ('student1', '$2a$12$LQv3c1yqBw3fXvjqKr0xJeG5VPa8k3x1bZa9w9yD8GxQ2VJ8Kg6gO', 'student1@quiz.com', 'John', 'Doe', false, true, NOW());
```

#### Add Sample Categories and Questions
```sql
-- Add categories
INSERT INTO categories (name, description, is_active, display_order, created_at, updated_at) VALUES
('Quantitative Aptitude', 'Mathematical and numerical problem solving', true, 1, NOW(), NOW()),
('Logical Reasoning', 'Logic puzzles and analytical thinking', true, 2, NOW(), NOW()),
('Verbal Ability', 'Language skills and comprehension', true, 3, NOW(), NOW()),
('General Knowledge', 'Current affairs and general awareness', true, 4, NOW(), NOW());

-- Add sample questions
INSERT INTO questions (category_id, question_text, option_a, option_b, option_c, option_d, correct_answer, explanation, is_active, created_at, updated_at) VALUES
(1, 'What is 15% of 200?', '25', '30', '35', '40', 'B', '15% of 200 = (15/100) × 200 = 30', true, NOW(), NOW()),
(1, 'If a train travels 60 km in 45 minutes, what is its speed in km/hr?', '75', '80', '85', '90', 'B', 'Speed = Distance/Time = 60 km ÷ (45/60) hr = 60 ÷ 0.75 = 80 km/hr', true, NOW(), NOW()),
(2, 'Complete the series: 2, 6, 12, 20, ?', '30', '32', '28', '24', 'A', 'Pattern: 2×1+0=2, 2×2+2=6, 3×3+3=12, 4×4+4=20, 5×5+5=30', true, NOW(), NOW());
```

---

## 🎮 How to Use the Application

### For Students
1. **Register**: Create an account with username and password
2. **Login**: Access your dashboard
3. **Take Quiz**: Select category and number of questions
4. **Answer Questions**: Navigate through questions with timer
5. **View Results**: Get instant feedback and explanations
6. **Track Progress**: Monitor performance over time

### For Administrators
1. **Login**: Use admin credentials
2. **Manage Categories**: Add/edit quiz categories
3. **Manage Questions**: Add/edit/delete questions
4. **View Statistics**: Monitor platform usage
5. **User Management**: View user activities

---

## 📚 Complete Code Explanation

### 1. Main Application Class (`QuizAppApplication.java`)
```java
@SpringBootApplication
public class QuizAppApplication {
    public static void main(String[] args) {
        SpringApplication.run(QuizAppApplication.class, args);
    }
    
    @Bean
    public BCryptPasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder(12);
    }
}
```

**Explanation:**
- `@SpringBootApplication`: Tells Spring this is the main application class
- `main()`: Entry point that starts the web server
- `@Bean`: Creates a password encoder for security
- `BCryptPasswordEncoder(12)`: Uses strong encryption with 12 rounds

### 2. User Entity (`User.java`)
Represents a user in the database with fields like username, password, email.

**Key Features:**
- Password validation (minimum 6 characters)
- Email format validation
- Username uniqueness
- Admin flag for authorization
- Timestamps for tracking

### 3. Controllers (Handle Web Requests)

**AuthController**: Manages login/registration
**QuizController**: Handles quiz flow
**AdminController**: Admin panel operations
**HomeController**: Dashboard and navigation

### 4. Services (Business Logic)

**UserService**: User management and authentication
**QuizService**: Quiz generation and scoring
**AdminService**: Administrative operations

### 5. Repositories (Database Access)

**UserRepository**: User data operations
**QuestionRepository**: Question queries
**CategoryRepository**: Category management
**QuizResultRepository**: Results storage

---

## 🔧 Configuration Files

### `pom.xml` (Maven Dependencies)
Defines all the libraries and frameworks the project uses:
- Spring Boot starters
- MySQL connector
- Security components
- Testing frameworks

### `application.properties` (Application Settings)
Contains configuration for:
- Database connection details
- Server port (8080)
- JPA settings
- Security configurations

---

## 🎨 Frontend Templates

### Thymeleaf Templates
- **login.html**: User authentication page
- **register.html**: New user registration
- **dashboard.html**: Main user interface
- **quiz-setup.html**: Quiz configuration
- **take-quiz.html**: Question display interface
- **quiz-result.html**: Results and scoring

### CSS Styling
- Bootstrap 5 for responsive design
- Custom CSS for branding
- Font Awesome icons
- Gradient backgrounds
- Modern card-based layout

---

## 🔒 Security Implementation

### Password Security
- BCrypt hashing with salt
- 12-round encryption
- No plain text storage
- Secure session management

### Access Control
- Role-based permissions
- Admin/Student separation
- Session timeout
- CSRF protection

---

## 🧪 Testing

### Running Tests
```bash
# Run all tests
mvn test

# Run specific test class
mvn test -Dtest=UserServiceTest

# Run with coverage
mvn test jacoco:report
```

### Test Structure
- Unit tests for services
- Integration tests for controllers
- Repository tests with test database

---

## 🚀 Deployment

### Local Deployment
```bash
# Build the application
mvn clean package

# Run the JAR file
java -jar target/online-quiz-platform-0.0.1-SNAPSHOT.jar
```

### Production Deployment
1. **Heroku**: Use the provided Procfile
2. **AWS**: Deploy to Elastic Beanstalk
3. **Docker**: Use the provided Dockerfile

---

## 📊 Database Schema

### Tables Overview
1. **users**: Store user accounts and profiles
2. **categories**: Quiz categories organization
3. **questions**: Question bank with options
4. **quiz_results**: Quiz attempts and scores

### Relationships
- Users → Quiz Results (One-to-Many)
- Categories → Questions (One-to-Many)
- Questions → Quiz Results (Many-to-Many through attempts)

---

## 🔍 Troubleshooting

### Common Issues

#### Database Connection Error
```
Check application.properties database settings
Verify MySQL is running: brew services start mysql
Test connection: mysql -u quiz_user -p
```

#### Port Already in Use
```
Change port in application.properties:
server.port=8081
```

#### Maven Dependencies Not Downloaded
```
In IntelliJ: File → Invalidate Caches and Restart
Command line: mvn clean install
```

#### Login Not Working
```
Check if sample users are inserted
Verify BCrypt password hashes
Clear browser cache/cookies
```

---

## 📈 Future Enhancements

### Planned Features
- **Timer per Question**: Individual question time limits
- **Difficulty Levels**: Easy, Medium, Hard questions
- **Certificates**: PDF certificate generation
- **Mobile App**: React Native companion app
- **AI Recommendations**: Personalized study suggestions
- **Multiplayer**: Real-time quiz competitions
- **Analytics Dashboard**: Advanced reporting
- **Export Data**: CSV/Excel export functionality

### Technical Improvements
- **Caching**: Redis for performance
- **Microservices**: Break into smaller services
- **API Documentation**: Swagger integration
- **Monitoring**: Application metrics
- **CI/CD**: Automated deployment pipeline

---

## 🤝 Contributing

### How to Contribute
1. Fork the repository
2. Create feature branch: `git checkout -b feature-name`
3. Make changes and test thoroughly
4. Commit changes: `git commit -m "Add feature"`
5. Push to branch: `git push origin feature-name`
6. Create Pull Request

### Code Standards
- Follow Java naming conventions
- Add comments for complex logic
- Write unit tests for new features
- Update documentation

---

## 📝 License

This project is licensed under the MIT License - see the LICENSE file for details.

---

## 📞 Support

### Getting Help
- **Documentation**: Check this README first
- **Issues**: Report bugs on GitHub Issues
- **Email**: support@quizmaster.com
- **Discord**: Join our community server

### FAQ

**Q: Can I modify the project for commercial use?**
A: Yes, under MIT license terms.

**Q: How do I add new question types?**
A: Extend the Question entity and update the quiz templates.

**Q: Can I integrate with external APIs?**
A: Yes, add the integration in the service layer.

**Q: How do I backup the database?**
A: Use mysqldump: `mysqldump -u root -p quiz_app > backup.sql`

---

## 🏆 Acknowledgments

- Spring Boot team for the excellent framework
- Bootstrap team for responsive design components
- Font Awesome for beautiful icons
- MySQL team for reliable database system
- Open source community for inspiration and support

---

**Happy Coding! 🎉**

For any questions or support, please don't hesitate to reach out!