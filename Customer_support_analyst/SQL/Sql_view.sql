--For Ticket
CREATE OR REPLACE VIEW vw_ticket_overview AS

SELECT
    COUNT(ticket_id) AS total_tickets,

    COUNT(*) FILTER (
        WHERE ticket_status = 'Resolved'
    ) AS resolved_tickets,

    COUNT(*) FILTER (
        WHERE ticket_status = 'Open'
    ) AS open_tickets,

    COUNT(*) FILTER (
        WHERE ticket_status = 'Pending'
    ) AS pending_tickets,

    COUNT(*) FILTER (
        WHERE ticket_status = 'Escalated'
    ) AS escalated_tickets

FROM tickets;

SELECT *
FROM vw_ticket_overview;


--For SLA
Create or replace view vm_sla_overview as

select
count(*) as total,

count(*) filter (
where resolution_hours<= sla_target_hours
) as sla_met,

count(*) filter (
where resolution_hours> sla_target_hours
) as sla_breach,

round(
count(*) filter (
where resolution_hours<= sla_target_hours)*100.0/(count(*)),2
) as sla_met_per,

round(
count(*) filter (
where resolution_hours> sla_target_hours)*100.0/(count(*)),2
) as sla_breach_per

from Tickets
where ticket_status = 'Resolved'

select * from vm_sla_overview

--For agent

DROP VIEW IF EXISTS public.vm_agent;

CREATE VIEW public.vm_agent AS
SELECT
    agent_id,

    COUNT(ticket_id) AS total_tickets,

    COUNT(*) FILTER (
        WHERE ticket_status = 'Resolved'
    ) AS resolved_tickets,

    ROUND(AVG(csat_score), 2) AS avg_csat_score,

    ROUND(
        AVG(resolution_hours) FILTER (
            WHERE ticket_status = 'Resolved'
        ), 2
    ) AS avg_resolution_hours,

    COUNT(*) FILTER (
        WHERE reopen_count > 0
    ) AS reopened_tickets

FROM public.tickets
GROUP BY agent_id;
select * from vm_agent

--For Monthly data

CREATE OR REPLACE VIEW vm_monthly AS

SELECT
    DATE_TRUNC('month', created_at) AS month,
    COUNT(ticket_id) AS total,

    ROUND(
        COUNT(*) FILTER (
            WHERE ticket_status = 'Resolved'
            AND resolution_hours <= sla_target_hours
        ) * 100.0 /
        NULLIF(
            COUNT(*) FILTER (
                WHERE ticket_status = 'Resolved'
            ), 0
        ),
        2
    ) AS met_per,

    ROUND(
        COUNT(*) FILTER (
            WHERE ticket_status = 'Resolved'
            AND resolution_hours > sla_target_hours
        ) * 100.0 /
        NULLIF(
            COUNT(*) FILTER (
                WHERE ticket_status = 'Resolved'
            ), 0
        ),
        2
    ) AS breach_per,

    ROUND(
        AVG(resolution_hours) FILTER (
            WHERE ticket_status = 'Resolved'
        ),
        2
    ) AS avge

FROM tickets
GROUP BY DATE_TRUNC('month', created_at)

Select * from vm_monthly
order by month asc

select* from vm_agent
limit 10
