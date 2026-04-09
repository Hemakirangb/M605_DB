INSERT INTO interviews
  (application_id, interview_type, interview_date, duration_mins, interviewer, location_or_link, outcome)
VALUES
  (LAST_INSERT_ID(), 'PHONE', DATE_ADD(NOW(), INTERVAL 5 DAY), 30, 'TBD', 'Phone call', 'PENDING');
