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

