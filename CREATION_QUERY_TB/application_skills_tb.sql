CREATE TABLE application_skills (
    application_id BIGINT NOT NULL,
    skill_id       BIGINT NOT NULL,
    required       BOOLEAN DEFAULT TRUE,
    PRIMARY KEY (application_id, skill_id),
    CONSTRAINT fk_as_app   FOREIGN KEY (application_id) REFERENCES job_applications(id) ON DELETE CASCADE,
    CONSTRAINT fk_as_skill FOREIGN KEY (skill_id)       REFERENCES skills(id)           ON DELETE CASCADE
);