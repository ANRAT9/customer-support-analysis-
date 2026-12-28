# Customer Support Operations & SLA Performance Analysis

## Project Overview

This project analyzes customer support operations using Excel, PostgreSQL, and Power BI to evaluate agent performance, customer satisfaction, ticket resolution efficiency, and Service Level Agreement (SLA) compliance.

The objective is to identify operational performance gaps, understand factors affecting customer experience, and provide data-driven recommendations to improve support efficiency.

## Business Problem

Customer support teams need to resolve customer issues efficiently while maintaining service quality and customer satisfaction.

This analysis focuses on answering key business questions:

- How effectively is the support team meeting SLA targets?
- Which agents handle the highest number of tickets?
- How efficiently are customer tickets being resolved?
- What is the overall level of customer satisfaction?
- Which issue categories contribute to support workload?
- How does support performance change over time?

## Dataset

- **Total Records:** 2,400 customer support tickets
- **Total Agents:** 45
- **Data Type:** Synthetic customer support dataset
- **Key Attributes:** Ticket ID, Agent ID, Created Date, Resolved Date, Channel, Issue Category, Priority, Ticket Status, First Response Time, Resolution Time, Reopen Count, CSAT Score, and SLA Target.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Data cleaning and preparation |
| PostgreSQL | Data analysis using SQL |
| Power BI | Interactive dashboard and visualization |

## Project Workflow

**1. Data Cleaning – Excel**
- Checked for duplicate ticket IDs.
- Reviewed missing values and inconsistent records.
- Standardized data for analysis.
- Prepared the cleaned dataset for PostgreSQL.

**2. Data Analysis – PostgreSQL**
- Analyzed ticket volume and resolution status.
- Evaluated SLA compliance and resolution time.
- Examined agent performance and customer satisfaction.
- Analyzed monthly support trends and issue categories.
- Created SQL views to support dashboard reporting.

**3. Dashboard Development – Power BI**
- Developed KPI cards to monitor overall support performance.
- Created visualizations for agent performance and operational trends.
- Presented key metrics to support business decision-making.

## Key Performance Indicators

| KPI | Result |
|---|---:|
| Total Tickets | 2,400 |
| Resolved Tickets | 1,875 |
| Total Agents | 45 |
| SLA Compliance | 80% |
| Average Resolution Time | 8.16 hours |
| Average CSAT Score | 3.47 |

## Key Findings

- Overall SLA compliance was 80%, indicating an opportunity to improve timely ticket resolution.
- The average resolution time was 8.16 hours, highlighting the importance of monitoring resolution efficiency.
- The average CSAT score was 3.47, making customer satisfaction an important area for improvement.
- Agent performance should be evaluated using multiple measures, including ticket volume, resolution time, SLA compliance, and customer satisfaction.

## Business Recommendations

1. **Improve SLA Compliance:** Review tickets that breach SLA targets and identify recurring causes of delays.
2. **Optimize Staffing:** Review workload distribution and staffing schedules during high-volume periods.
3. **Monitor Agent Performance:** Use a balanced scorecard instead of evaluating agents only by the number of tickets resolved.
4. **Improve Customer Satisfaction:** Investigate low CSAT scores and recurring customer complaints.
5. **Monitor Operational KPIs:** Use Power BI dashboards to track performance and identify areas requiring attention.

## Project Deliverables

- Excel cleaned dataset
- PostgreSQL SQL analysis queries
- SQL views
- Power BI interactive dashboard
- Project findings document
- Business recommendations document

## Conclusion

This project demonstrates how Excel, SQL, and Power BI can be used together to transform raw customer support data into meaningful business insights.

The analysis highlights opportunities to improve SLA compliance, optimize support operations, monitor agent performance, and enhance customer satisfaction.

---

**Skills Demonstrated:** Data Cleaning | SQL | PostgreSQL | KPI Analysis | Data Visualization | Power BI | Business Analysis | Data-Driven Decision Making
