# Chinook Music Store — SQL Business Analysis

A SQL-based analysis of a relational music store database, exploring customer spending, sales trends, genre and artist performance, and customer retention.

## Tools Used
- SQLite (Chinook sample database)
- DB Browser for SQLite

## About the Dataset
The Chinook database is a sample relational database representing a digital music store. It contains 11 tables, including customers, invoices, invoice line items, tracks, albums, artists, genres, and employees.

## Business Questions & Key Findings

**1. Who are the top customers by revenue?**
Helena Holý is the highest-spending customer at $49.62, closely followed by Richard Cunningham ($47.62) and Luis Rojas ($46.62).

**2. Which genres sell the most?**
Rock dominates with 835 tracks sold — more than double the next genre, Latin (386). Metal (264) and Alternative & Punk (244) round out the top performers.

**3. What does the monthly revenue trend look like?**
Revenue is consistent month-over-month at roughly $37.62, with a slightly lower start in January 2009 ($35.64), suggesting stable, recurring demand rather than seasonal spikes.

**4. Which countries have the highest average order value?**
Chile leads with an average order value of $6.66, followed closely by Ireland and Hungary (both ~$6.52).

**5. Which customers are at risk of churn?**
28 customers have not made a purchase in 6+ months relative to the most recent invoice date in the dataset, including Leonie Köhler and František Wichterlová — a clear target list for re-engagement campaigns.

**6. Who are the top-performing employees?**
Jane Peacock leads in supported sales at $833.04, followed by Margaret Park ($775.40) and Steve Johnson ($720.16).

**7. Which artists are most popular?**
Iron Maiden tops the list with 140 tracks sold, ahead of U2 (107) and Metallica (91) — showing rock-oriented artists drive the bulk of sales, consistent with the genre finding above.

## Skills Demonstrated
- Joins across multiple related tables
- Aggregate functions (SUM, COUNT, AVG)
- GROUP BY / HAVING for conditional aggregation
- Subqueries
- Window functions (RANK)
- Date functions for time-series and retention analysis

## Files
- chinook_analysis.sql — all 7 queries with comments
- README.md — this file