-- ========================================
-- CORRECT TABLE STRUCTURE AND DATA FOR QUIZ APP
-- Based on the actual Java entity classes
-- ========================================

-- Make sure we're using the correct database
USE quiz_app;

-- Drop existing tables if they exist (to recreate with correct structure)
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS quiz_results;
DROP TABLE IF EXISTS questions;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS users;
SET FOREIGN_KEY_CHECKS = 1;

-- Create USERS table (matches User.java entity)
CREATE TABLE users (
                       id BIGINT NOT NULL AUTO_INCREMENT,
                       username VARCHAR(50) NOT NULL UNIQUE,
                       password VARCHAR(255) NOT NULL,
                       email VARCHAR(255),
                       first_name VARCHAR(50),
                       last_name VARCHAR(50),
                       is_admin BOOLEAN DEFAULT FALSE,
                       is_active BOOLEAN DEFAULT TRUE,
                       created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
                       last_login DATETIME,
                       PRIMARY KEY (id)
);

-- Create CATEGORIES table (matches Category.java entity)
CREATE TABLE categories (
                            id BIGINT NOT NULL AUTO_INCREMENT,
                            name VARCHAR(100) NOT NULL UNIQUE,
                            description TEXT,
                            is_active BOOLEAN DEFAULT TRUE,
                            display_order INT DEFAULT 0,
                            created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
                            updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
                            PRIMARY KEY (id)
);

-- Create QUESTIONS table (matches Question.java entity)
CREATE TABLE questions (
                           id BIGINT NOT NULL AUTO_INCREMENT,
                           category_id BIGINT NOT NULL,
                           question_text TEXT NOT NULL,
                           option_a VARCHAR(255) NOT NULL,
                           option_b VARCHAR(255) NOT NULL,
                           option_c VARCHAR(255) NOT NULL,
                           option_d VARCHAR(255) NOT NULL,
                           correct_answer CHAR(1) NOT NULL,
                           explanation TEXT,
                           difficulty_level VARCHAR(20) DEFAULT 'MEDIUM',
                           is_active BOOLEAN DEFAULT TRUE,
                           created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
                           updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
                           created_by VARCHAR(50),
                           PRIMARY KEY (id),
                           FOREIGN KEY (category_id) REFERENCES categories(id)
);

-- Create QUIZ_RESULTS table (matches QuizResult.java entity)
CREATE TABLE quiz_results (
                              id BIGINT NOT NULL AUTO_INCREMENT,
                              user_id BIGINT NOT NULL,
                              category_id BIGINT,
                              category_name VARCHAR(100),
                              total_questions INT NOT NULL,
                              correct_answers INT DEFAULT 0,
                              incorrect_answers INT DEFAULT 0,
                              score_percentage DECIMAL(5,2),
                              time_taken_minutes INT,
                              time_taken_seconds INT,
                              started_at DATETIME DEFAULT CURRENT_TIMESTAMP,
                              completed_at DATETIME,
                              quiz_type VARCHAR(20) DEFAULT 'PRACTICE',
                              difficulty_level VARCHAR(20),
                              PRIMARY KEY (id),
                              FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Insert sample categories
INSERT INTO categories (name, description, is_active, display_order) VALUES
                                                                         ('Quantitative Aptitude', 'Mathematical and numerical problem solving questions', TRUE, 1),
                                                                         ('Logical Reasoning', 'Logic puzzles and analytical thinking questions', TRUE, 2),
                                                                         ('Verbal Ability', 'Language skills and comprehension questions', TRUE, 3),
                                                                         ('General Knowledge', 'Current affairs and general awareness questions', TRUE, 4);

-- Insert sample users with BCrypt encoded passwords
-- Password for all users: password123
-- BCrypt hash: $2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.
INSERT INTO users (username, password, email, first_name, last_name, is_admin, is_active) VALUES
                                                                                              ('admin', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'admin@quiz.com', 'Admin', 'User', TRUE, TRUE),
                                                                                              ('student1', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'student1@quiz.com', 'John', 'Doe', FALSE, TRUE),
                                                                                              ('student2', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'student2@quiz.com', 'Jane', 'Smith', FALSE, TRUE);

-- Insert sample questions for Quantitative Aptitude (category_id = 1)
INSERT INTO questions (category_id, question_text, option_a, option_b, option_c, option_d, correct_answer, explanation, created_by) VALUES
                                                                                                                                        (1, 'What is 15% of 200?', '25', '30', '35', '40', 'B', '15% of 200 = (15/100) × 200 = 0.15 × 200 = 30', 'admin'),
                                                                                                                                        (1, 'If a train travels 60 km in 45 minutes, what is its speed in km/hr?', '75', '80', '85', '90', 'B', 'Speed = Distance/Time = 60 km ÷ (45/60) hr = 60 ÷ 0.75 = 80 km/hr', 'admin'),
                                                                                                                                        (1, 'The average of 5 numbers is 20. If one number is excluded, the average becomes 15. What is the excluded number?', '30', '35', '40', '45', 'C', 'Sum of 5 numbers = 5 × 20 = 100. Sum of 4 numbers = 4 × 15 = 60. Excluded number = 100 - 60 = 40', 'admin');

-- Insert sample questions for Logical Reasoning (category_id = 2)
INSERT INTO questions (category_id, question_text, option_a, option_b, option_c, option_d, correct_answer, explanation, created_by) VALUES
                                                                                                                                        (2, 'Complete the series: 2, 6, 12, 20, ?', '30', '32', '28', '24', 'A', 'Pattern: n(n+1) where n = 2,3,4,5... Next: 5×6 = 30', 'admin'),
                                                                                                                                        (2, 'If all roses are flowers and some flowers are red, which statement is definitely true?', 'All roses are red', 'Some roses may be red', 'No roses are red', 'All red things are roses', 'B', 'Since all roses are flowers and some flowers are red, it is possible that some roses are among the red flowers', 'admin');

-- Insert sample questions for Verbal Ability (category_id = 3)
INSERT INTO questions (category_id, question_text, option_a, option_b, option_c, option_d, correct_answer, explanation, created_by) VALUES
                                                                                                                                        (3, 'Choose the word most similar in meaning to "ABUNDANT":', 'Scarce', 'Plentiful', 'Moderate', 'Limited', 'B', 'Abundant means existing in large quantities; plentiful has the same meaning', 'admin'),
                                                                                                                                        (3, 'Identify the correctly spelled word:', 'Recieve', 'Receive', 'Receve', 'Receave', 'B', 'The correct spelling is "Receive" - remember "i before e except after c"', 'admin');

-- Insert sample questions for General Knowledge (category_id = 4)
INSERT INTO questions (category_id, question_text, option_a, option_b, option_c, option_d, correct_answer, explanation, created_by) VALUES
                                                                                                                                        (4, 'What is the capital of Australia?', 'Sydney', 'Melbourne', 'Canberra', 'Perth', 'C', 'Canberra is the capital city of Australia, though Sydney and Melbourne are larger cities', 'admin'),
                                                                                                                                        (4, 'Which planet is known as the Red Planet?', 'Venus', 'Mars', 'Jupiter', 'Saturn', 'B', 'Mars is called the Red Planet due to iron oxide (rust) on its surface giving it a reddish appearance', 'admin');

-- Verify data insertion
SELECT 'Database setup completed successfully!' as Status;
SELECT 'Users' as TableName, COUNT(*) as RecordCount FROM users
UNION ALL
SELECT 'Categories', COUNT(*) FROM categories
UNION ALL
SELECT 'Questions', COUNT(*) FROM questions
UNION ALL
SELECT 'Quiz Results', COUNT(*) FROM quiz_results;

-- Test user credentials
SELECT username, is_admin, is_active FROM users;

COMMIT;