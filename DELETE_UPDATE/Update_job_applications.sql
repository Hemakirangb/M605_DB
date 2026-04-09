UPDATE job_applications
SET status = 'WITHDRAWN'
WHERE status = 'APPLIED'
  AND applied_date < DATE_SUB(CURDATE(), INTERVAL 90 DAY);