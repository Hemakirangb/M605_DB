DELETE FROM job_applications
WHERE status = 'REJECTED'
  AND applied_date < DATE_SUB(CURDATE(), INTERVAL 6 MONTH);