-- Question: Analyze the event impact by comparing weeks with events vs weeks without events. 
-- Show: event status ('With Event' or 'No Event'), count of 
-- weeks, average patient satisfaction, and average staff morale.
-- Order by average patient satisfaction descending.
SELECT
  CASE WHEN event IS NOT NULL AND event <> 'none' THEN 'With Event' ELSE 'No Event' END AS event_status,
  COUNT(*) AS count_weeks,
  AVG(patient_satisfaction) AS avg_patient_satisfaction,
  AVG(staff_morale) AS avg_staff_morale
FROM services_weekly
GROUP BY event_status
ORDER BY avg_patient_satisfaction DESC;
