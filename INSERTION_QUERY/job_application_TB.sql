INSERT INTO job_applications
  (user_id, company_id, position, status, applied_date, salary_min, salary_max, location, is_remote, priority, source)
VALUES
  (1, 1, 'Principal Software Engineer', 'APPLIED', CURDATE(), 180000, 230000, 'Mountain View, CA', 0, 5, 'LinkedIn');
