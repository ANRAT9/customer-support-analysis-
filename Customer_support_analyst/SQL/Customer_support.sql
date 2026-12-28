Select current_database();
Create TABLE Tickets (
ticket_id varchar(20),
customer_id	varchar(20),
agent_id varchar(20),
created_at Timestamp,
resolved_at timestamp,
channel	varchar(50),
issue_category varchar(200),
priority varchar(20),
product_line varchar(100),
ticket_status varchar(50),
sla_target_hours Numeric(10,2),
first_response_minutes numeric(10,2),
reopen_count int,
csat_score numeric(3,1),
resolution_hours numeric(10,2),
escalated_flag varchar(3)

)

SELECT * FROM  Tickets


COPY Tickets(ticket_id, customer_id,	agent_id,	created_at,	resolved_at,	channel,	issue_category,	priority,	product_line,	ticket_status,	sla_target_hours,	first_response_minutes,	reopen_count,	csat_score,	resolution_hours,	escalated_flag
)
FROM 'C:\Users\Rohan Singh\Desktop\Tickets.csv'
DELIMITER ','
CSV HEADER
ENCODING 'WIN1252';


SELECT
    current_user,
    current_database(),
    inet_server_port();


ALTER USER postgres WITH PASSWORD '123456789';

--What is the total number of tickets in the dataset?

SELECT COUNT(*) FROM Tickets

--What is the earliest and latest ticket creation date?

SELECT ticket_id, created_at FROM Tickets
order by created_at desc limit 1

SELECT ticket_id, created_at FROM Tickets
order by created_at asc limit 1

--How many unique customers have contacted customer support?

SELECT COUNT(distinct(customer_id)) FROM Tickets

--How many agents are working in the support team?
 
SELECT COUNT(distinct(agent_id)) FROM Tickets

--What different ticket statuses exist in the business?

SELECT distinct(ticket_status) FROM Tickets

--How many tickets are Open, Pending, Resolved, and Escalated?
SELECT ticket_status, COUNT(ticket_status) FROM Tickets
GROUP by ticket_status
having ticket_status in ('Open','Pending','Resolved','Escalated')

--Which issue categories are generating customer complaints?

SELECT issue_category, COUNT(DISTINCT(issue_category))
FROM Tickets
GROUP by issue_category

--How many tickets are Open, Pending, Resolved, and Escalated?

SELECT ticket_status, COUNT(ticket_status)from Tickets
group by ticket_status

--Which communication channel receives the highest number of tickets?
SELECT channel, COUNT(ticket_id)
FROM Tickets
GROUP by channel
order by COUNT(ticket_id) desc

--How are tickets distributed across Low, Medium, and High priorities?
SELECT priority, COUNT(Ticket_id)
FROM Tickets
GROUP by priority


--Are there any duplicate ticket IDs in the database?
SELECT ticket_id, count(*)
From Tickets
group by ticket_id
having count(*)>1

--Which issue category receives the highest number of tickets?

SELECT issue_category, COUNT(ticket_id) AS Tolat_tickets
FROM Tickets
GROUP by issue_category
ORDER by Tolat_tickets desc

--Which communication channel generates the most customer support requests?
SELECT channel, count(ticket_id) AS Tolat_tickets
FROM Tickets
Group by channel
Order by Tolat_tickets DESC


--What percentage of total tickets are resolved, pending, open, and escalated?

SELECT ticket_status, COUNT(*) AS Total,
ROUND(
count (*) *100.0 / (SELECT count(*) from Tickets),2
) AS percentage
FROM Tickets
where ticket_status IN ('Open','Resolved','Pending','Escalated')
Group by ticket_status
Order by percentage DESC


--Which priority level has the highest number of unresolved tickets?
SELECT priority, ticket_status, count(*) as Ticket
FROM Tickets
WHERE ticket_status IN ('Open', 'Pending')
Group by ticket_status,priority
Order by priority DESC

--What is the average resolution time for resolved tickets?
SELECT ticket_status,Round(avg(resolution_hours),2) AS avg_time
FROM Tickets
Group by ticket_status
having ticket_status = 'Resolved'

--What is the average first response time for each communication channel?
SELECT channel, Round(avg(First_response_minutes)/60,2) as avg_time
FROM Tickets
Group by channel


--Which issue categories take the longest time to resolve?
SELECT issue_category, round(AVG(resolution_hours),2) as time_take
FROM Tickets
Group by issue_category
order by time_take desc



--How many tickets have been reopened at least once?
SELECT 
    COUNT(*) AS reopened_tickets
FROM tickets
WHERE reopen_count > 0;



--What percentage of total tickets have been escalated?
SELECT ticket_status
,COUNT(*) AS TOTAL,
ROUND(
COUNT(*)*100.0 / (SELECT COUNT(*) FROM Tickets),2
) as percentage
FROM Tickets
where ticket_status in ('Escalated')
Group  by ticket_status


--How is ticket volume changing month by month?
Select  date_trunc('month',created_at) as month, count(*) as total
from Tickets
group by month
order by month



How many resolved tickets were resolved within their SLA target?
Select  count(*) as total
from Tickets
where resolution_hours <= sla_target_hours
and ticket_status in ('Resolved')

--How many resolved tickets breached their SLA target?


Select  count(*) as total
from Tickets
where resolution_hours > sla_target_hours
and ticket_status in ('Resolved')

--What is the overall SLA compliance percentage?
with sla_met as (Select  count(*) as met
from Tickets
where resolution_hours <= sla_target_hours
and ticket_status = 'Resolved'
),

 resolved as(Select count(*) as total
from Tickets
where ticket_status = 'Resolved'
)

select *, round((sla_met.met*100.0)/ resolved.total, 2) as sla_compliance
From  sla_met, resolved



--Which issue category has the highest SLA breach percentage?

with sla_breach as (SELECT issue_category, count(*)as breach
from Tickets
where resolution_hours > sla_target_hours
group by issue_category),

resolved as(Select count(*) as total
from Tickets)


select *, Round((sla_breach.breach*100.0)/resolved.total,2)
from sla_breach, resolved
order by  Round((sla_breach.breach*100.0)/resolved.total,2) desc




--What percentage of resolved tickets met the SLA target, and which issue categories have the highest SLA breach rates?

with sla_met as (Select  count(*) as met
from Tickets
where resolution_hours <= sla_target_hours
and ticket_status = 'Resolved'),
 sla_breach as (SELECT issue_category, count(*)as breach
from Tickets
where resolution_hours > sla_target_hours
group by issue_category)

Select *, round((sla_met.met *100.0)/sla_breach.breach,2)
from sla_met, sla_breach


--Which agents handle the highest ticket volumes, and how do their average resolution times and CSAT scores compare?
select agent_id, avg(csat_score) as csat,
avg(resolution_hours) filter(where ticket_status = 'Resolved')as time_take,
count(ticket_id)as totl_vol
from Tickets
group by agent_id
order by count(ticket_id) desc

--Which issue categories and support channels receive the lowest CSAT scores, and is there a relationship with resolution time or ticket reopening?
select issue_category, channel, count(ticket_id) as total ,avg(csat_score)csat, avg(reopen_count) as reopen
, avg(resolution_hours) as time
from Tickets
Group by issue_category, channel
order by  avg(csat_score)

--Which issue categories, priorities, and channels have the highest escalation and ticket reopening rates?

select issue_category, priority, channel,
count(*) filter(where escalated_flag
 = 'Yes ') as escalted,
 count(*) filter(where reopen_count>0 ) as reopen
 from Tickets

 group by issue_category,priority, channel


--How are ticket volume, SLA compliance, average resolution time, and customer satisfaction changing month over month?
with monthly as(
select
date_trunc('month',created_at) as month,
count(ticket_id) as total,
count(*) filter (where
ticket_status ='Resolved' and resolution_hours<=sla_target_hours )as sla_met,
count(*) filter (
where ticket_status = 'Resloved') as resolved,
avg(csat_score)as score,
avg(resolution_hours) as take
from Tickets
group by date_trunc('month',created_at)

)
Select month,sla_met, resolved, score,take, total
from
 monthly
 order by month
select * from Tickets

