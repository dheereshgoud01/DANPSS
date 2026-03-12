-- SESSION 2 OUTPUT: Relational Schema & 3NF Normalized Database Design
-- DIGITAL ALUMNI NETWORKING & PLACEMENT SUPPORT SYSTEM (DANPSS)

CREATE DATABASE IF NOT EXISTS danpss_db;
USE danpss_db;

-- 1. Base Users Table
-- Normalization: Isolates authentication and base attributes to avoid duplication.
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role ENUM('STUDENT', 'ALUMNI', 'PLACEMENT_OFFICER', 'ADMIN') NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Student Profiles
-- 3NF: Depends entirely on user_id. Academic details specific to students.
CREATE TABLE student_profiles (
    student_id INT PRIMARY KEY,
    roll_number VARCHAR(20) UNIQUE NOT NULL,
    department VARCHAR(50) NOT NULL,
    batch_year INT NOT NULL,
    cgpa DECIMAL(4,2),
    skills TEXT, -- Comma-separated or serialized
    resume_url VARCHAR(255),
    FOREIGN KEY (student_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- 3. Alumni Profiles
-- 3NF: Depends entirely on user_id. Career details specific to alumni.
CREATE TABLE alumni_profiles (
    alumni_id INT PRIMARY KEY,
    graduated_year INT NOT NULL,
    current_company VARCHAR(100),
    designation VARCHAR(100),
    industry VARCHAR(100),
    linkedin_url VARCHAR(255),
    mentorship_available BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (alumni_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- 4. Job & Internship Postings
-- 3NF: Job details depend on the job_id. Added by either an Alumni or Placement Officer.
CREATE TABLE jobs (
    job_id INT AUTO_INCREMENT PRIMARY KEY,
    posted_by INT NOT NULL, -- References users(user_id)
    title VARCHAR(100) NOT NULL,
    company VARCHAR(100) NOT NULL,
    job_type ENUM('JOB', 'INTERNSHIP') NOT NULL,
    description TEXT,
    required_skills TEXT,
    eligibility_criteria TEXT,
    location VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (posted_by) REFERENCES users(user_id) ON DELETE CASCADE
);

-- 5. Applications
-- Resolves the many-to-many relationship between Students and Jobs.
CREATE TABLE applications (
    application_id INT AUTO_INCREMENT PRIMARY KEY,
    job_id INT NOT NULL,
    student_id INT NOT NULL,
    status ENUM('PENDING', 'REVIEWED', 'INTERVIEW_SCHEDULED', 'ACCEPTED', 'REJECTED') DEFAULT 'PENDING',
    applied_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (job_id) REFERENCES jobs(job_id) ON DELETE CASCADE,
    FOREIGN KEY (student_id) REFERENCES student_profiles(student_id) ON DELETE CASCADE
);

-- 6. Mentorship Connections
-- Resolves many-to-many relationship between Students and Alumni for mentorship.
CREATE TABLE mentorships (
    mentorship_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    alumni_id INT NOT NULL,
    status ENUM('REQUESTED', 'ACCEPTED', 'DECLINED', 'COMPLETED') DEFAULT 'REQUESTED',
    message TEXT,
    requested_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES student_profiles(student_id) ON DELETE CASCADE,
    FOREIGN KEY (alumni_id) REFERENCES alumni_profiles(alumni_id) ON DELETE CASCADE
);

-- 7. Placement Records
-- 3NF: Dependent only on record_id. Represents the final outcome.
CREATE TABLE placement_records (
    record_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    company_placed VARCHAR(100) NOT NULL,
    job_role VARCHAR(100) NOT NULL,
    package_lpa DECIMAL(5,2),
    placement_date DATE NOT NULL,
    FOREIGN KEY (student_id) REFERENCES student_profiles(student_id) ON DELETE CASCADE
);
