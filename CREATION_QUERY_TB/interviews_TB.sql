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