SELECT
    ja.id,
    c.name         AS company,
    ja.position,
    i.interview_type,
    i.interview_date,
    i.interviewer,
    i.location_or_link
FROM job_applications ja
JOIN companies c   ON ja.company_id = c.id
JOIN interviews i  ON ja.id = i.application_id
WHERE i.interview_date BETWEEN NOW() AND DATE_ADD(NOW(), INTERVAL 14 DAY)
  AND i.outcome = 'PENDING'
ORDER BY i.interview_date;