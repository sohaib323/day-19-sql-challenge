Day 19 (25/11): Window Functions - ROW_NUMBER, RANK, DENSE_RANK

### Practice Questions:

1. Rank patients by satisfaction score within each service.
2. Assign row numbers to staff ordered by their name.
3. Rank services by total patients admitted.

select 
patient_id,
satisfaction
service,
dense_rank() over (partition by service order by satisfaction) as Rank_wise
from patients;


select 
staff_id,
staff_name,
row_number() over (order by staff_name) as ordered_name from staff;


select 
service,
sum(patients_admitted)as total_wise,
dense_rank() over(order by sum(patients_admitted)) as rank_wise
from services_weekly
group by service
order by rank_wise;



### Daily Challenge:

**Question:** For each service, rank the weeks by patient satisfaction score (highest first).
Show service, week, patient_satisfaction, patients_admitted, and the rank. Include only the top 3 weeks per service.

with subbu as(
select 
service,
week,
patient_satisfaction,
patients_admitted,
Rank() over (partition by service order by patient_satisfaction desc) as highest_rank
from services_weekly)
select *from subbu 
where highest_rank = 3;









