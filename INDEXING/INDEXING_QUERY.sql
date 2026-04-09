-- Composite index for common filter: user + status
CREATE INDEX idx_app_user_status ON job_applications (user_id, status);

-- Composite index for date-range queries
CREATE INDEX idx_app_user_date ON job_applications (user_id, applied_date DESC);

-- Index for interview scheduling queries
CREATE INDEX idx_interview_date_outcome ON interviews (interview_date, outcome);

-- EXPLAIN example (run this to verify index usage)
EXPLAIN SELECT ja.id, c.name, ja.position, ja.status
FROM job_applications ja
JOIN companies c ON ja.company_id = c.id
WHERE ja.user_id = 1 AND ja.status = 'INTERVIEW'
ORDER BY ja.applied_date DESC;