SELECT
    c.name      AS company,
    ja.position,
    ja.status,
    ja.applied_date,
    CONCAT('$', FORMAT(ja.salary_min,0), ' – $', FORMAT(ja.salary_max,0)) AS salary_range
FROM job_applications ja
JOIN companies c ON ja.company_id = c.id
WHERE ja.is_remote = 1
ORDER BY ja.applied_date DESC;
