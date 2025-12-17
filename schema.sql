-- Database schema for "Individual work of the department with students"
-- Create database
CREATE DATABASE IF NOT EXISTS department_students_db;
USE department_students_db;

-- Table 1: Students
CREATE TABLE IF NOT EXISTS students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20),
    group_name VARCHAR(50),
    enrollment_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Table 2: Teachers
CREATE TABLE IF NOT EXISTS teachers (
    teacher_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20),
    department VARCHAR(100),
    position VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Table 3: Topics
CREATE TABLE IF NOT EXISTS topics (
    topic_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    teacher_id INT,
    subject_area VARCHAR(100),
    difficulty_level VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id) ON DELETE SET NULL
);

-- Table 4: Work Schedule
CREATE TABLE IF NOT EXISTS work_schedule (
    schedule_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    topic_id INT NOT NULL,
    scheduled_date DATE NOT NULL,
    scheduled_time TIME,
    status VARCHAR(50) DEFAULT 'scheduled',
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (topic_id) REFERENCES topics(topic_id) ON DELETE CASCADE
);

-- Table 5: Task Completion
CREATE TABLE IF NOT EXISTS task_completion (
    task_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    topic_id INT NOT NULL,
    task_description TEXT NOT NULL,
    completion_date DATE,
    status VARCHAR(50) DEFAULT 'pending',
    grade INT,
    feedback TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (topic_id) REFERENCES topics(topic_id) ON DELETE CASCADE
);

-- Table 6: Information Materials
CREATE TABLE IF NOT EXISTS information_materials (
    material_id INT AUTO_INCREMENT PRIMARY KEY,
    topic_id INT NOT NULL,
    title VARCHAR(255) NOT NULL,
    material_type VARCHAR(50),
    file_path VARCHAR(500),
    description TEXT,
    upload_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (topic_id) REFERENCES topics(topic_id) ON DELETE CASCADE
);

-- Table 7: Student Questions
CREATE TABLE IF NOT EXISTS student_questions (
    question_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    topic_id INT,
    question_text TEXT NOT NULL,
    asked_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'unanswered',
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (topic_id) REFERENCES topics(topic_id) ON DELETE SET NULL
);

-- Table 8: Teacher Answers
CREATE TABLE IF NOT EXISTS teacher_answers (
    answer_id INT AUTO_INCREMENT PRIMARY KEY,
    question_id INT NOT NULL,
    teacher_id INT NOT NULL,
    answer_text TEXT NOT NULL,
    answered_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (question_id) REFERENCES student_questions(question_id) ON DELETE CASCADE,
    FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id) ON DELETE CASCADE
);

-- Insert sample data
INSERT INTO students (first_name, last_name, email, phone, group_name, enrollment_date) VALUES
('Ivan', 'Petrov', 'ivan.petrov@university.edu', '123456789', 'CS-2021', '2021-09-01'),
('Maria', 'Ivanova', 'maria.ivanova@university.edu', '987654321', 'CS-2021', '2021-09-01');

INSERT INTO teachers (first_name, last_name, email, phone, department, position) VALUES
('Oleksandr', 'Sidorov', 'o.sidorov@university.edu', '111222333', 'Computer Science', 'Professor'),
('Natalia', 'Kovalenko', 'n.kovalenko@university.edu', '444555666', 'Computer Science', 'Associate Professor');

INSERT INTO topics (title, description, teacher_id, subject_area, difficulty_level) VALUES
('Database Design', 'Fundamentals of database design and normalization', 1, 'Databases', 'Intermediate'),
('Haskell Programming', 'Functional programming with Haskell', 2, 'Programming', 'Advanced');

