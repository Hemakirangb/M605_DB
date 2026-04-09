

DROP DATABASE IF EXISTS job_tracker_db;
CREATE DATABASE job_tracker_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE job_tracker_db;


CREATE TABLE users (
    id           BIGINT AUTO_INCREMENT PRIMARY KEY,
    full_name    VARCHAR(100)  NOT NULL,
    email        VARCHAR(150)  NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    phone        VARCHAR(20),
    location     VARCHAR(100),
    linkedin_url VARCHAR(255),
    created_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    is_active    BOOLEAN DEFAULT TRUE,
    INDEX idx_users_email (email)
);


CREATE TABLE companies (
    id           BIGINT AUTO_INCREMENT PRIMARY KEY,
    name         VARCHAR(150)  NOT NULL,
    industry     VARCHAR(100),
    website      VARCHAR(255),
    headquarters VARCHAR(150),
    size_range   VARCHAR(50), 
    description  TEXT,
    created_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_companies_name (name),
    INDEX idx_companies_industry (industry)
);


CREATE TABLE job_applications (
    id             BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id        BIGINT NOT NULL,
    company_id     BIGINT NOT NULL,
    position       VARCHAR(150) NOT NULL,
    status         ENUM('APPLIED','INTERVIEW','OFFER','REJECTED','WITHDRAWN','ACCEPTED')
                   NOT NULL DEFAULT 'APPLIED',
    applied_date   DATE NOT NULL,
    job_url        VARCHAR(500),
    salary_min     DECIMAL(10,2),
    salary_max     DECIMAL(10,2),
    salary_currency VARCHAR(10) DEFAULT 'USD',
    location       VARCHAR(100),
    is_remote      BOOLEAN DEFAULT FALSE,
    job_description TEXT,
    cover_letter   TEXT,
    priority       TINYINT DEFAULT 3 CHECK (priority BETWEEN 1 AND 5),
    source         VARCHAR(100),   -- LinkedIn, Indeed, Referral, etc.
    created_at     TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at     TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_app_user    FOREIGN KEY (user_id)    REFERENCES users(id)     ON DELETE CASCADE,
    CONSTRAINT fk_app_company FOREIGN KEY (company_id) REFERENCES companies(id) ON DELETE RESTRICT,
    INDEX idx_app_user   (user_id),
    INDEX idx_app_status (status),
    INDEX idx_app_date   (applied_date),
    INDEX idx_app_company (company_id)
);


CREATE TABLE interviews (
    id              BIGINT AUTO_INCREMENT PRIMARY KEY,
    application_id  BIGINT NOT NULL,
    interview_type  ENUM('PHONE','VIDEO','ONSITE','TECHNICAL','HR','FINAL') NOT NULL,
    interview_date  DATETIME NOT NULL,
    duration_mins   INT DEFAULT 60,
    interviewer     VARCHAR(150),
    location_or_link VARCHAR(300),
    outcome         ENUM('PENDING','PASSED','FAILED','CANCELLED') DEFAULT 'PENDING',
    feedback        TEXT,
    notes           TEXT,
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_interview_app FOREIGN KEY (application_id)
        REFERENCES job_applications(id) ON DELETE CASCADE,
    INDEX idx_interview_app  (application_id),
    INDEX idx_interview_date (interview_date)
);


CREATE TABLE contacts (
    id             BIGINT AUTO_INCREMENT PRIMARY KEY,
    application_id BIGINT NOT NULL,
    full_name      VARCHAR(100) NOT NULL,
    title          VARCHAR(100),
    email          VARCHAR(150),
    phone          VARCHAR(30),
    linkedin_url   VARCHAR(255),
    relationship   VARCHAR(50),   -- Recruiter, Hiring Manager, Referral
    notes          TEXT,
    created_at     TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_contact_app FOREIGN KEY (application_id)
        REFERENCES job_applications(id) ON DELETE CASCADE,
    INDEX idx_contact_app (application_id)
);


CREATE TABLE skills (
    id         BIGINT AUTO_INCREMENT PRIMARY KEY,
    name       VARCHAR(100) NOT NULL UNIQUE,
    category   VARCHAR(50)   
);




CREATE TABLE application_skills (
    application_id BIGINT NOT NULL,
    skill_id       BIGINT NOT NULL,
    required       BOOLEAN DEFAULT TRUE,
    PRIMARY KEY (application_id, skill_id),
    CONSTRAINT fk_as_app   FOREIGN KEY (application_id) REFERENCES job_applications(id) ON DELETE CASCADE,
    CONSTRAINT fk_as_skill FOREIGN KEY (skill_id)       REFERENCES skills(id)           ON DELETE CASCADE
);
