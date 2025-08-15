🏅 Olympic Athlete Events SQL Analysis

This project is a complete SQL-based analysis of historical Olympic Games data, focusing on athlete performance, participation trends, and medal statistics. Using two datasets – athlete_events.csv and noc_regions.csv – the analysis covers over a century of Olympic history from 1896 to 2016.

The athlete_events.csv dataset contains detailed records of athletes, including personal attributes (name, age, height, weight, gender), sporting details (sport, event, year, season), and achievements (medals won). The noc_regions.csv dataset maps National Olympic Committee (NOC) codes to their respective countries or regions.

The SQL script Athlete Events Queries.sql contains 30 queries grouped into three difficulty levels:

Level 1 – Basic Exploration:
Retrieve initial records, list unique sports, display Olympic years, and filter athletes by gender, country, height, or year. Identify the tallest, youngest, and oldest participants and view events for a specific country/year combination.

Level 2 – Intermediate Analysis:
Count athletes per sport, tally medals by country, calculate average athlete age by year, and identify the tallest athlete per country. Determine female participation counts, seasonal athlete numbers, and countries with older-than-average athletes.

Level 3 – Advanced Insights:
Rank top gold medalists, find multi-Olympic participants, identify the country with the widest sport variety in a specific year, and use window functions (RANK()) to determine yearly top athletes. Analyze medal-to-athlete ratios, identify youngest gold medalists, and find athletes who competed in both Summer and Winter Games.

Key SQL techniques used include:

JOINs to merge athlete and region data.

Aggregate functions (COUNT, SUM, AVG) for statistics.

Filtering with WHERE, HAVING, and DISTINCT.

Window functions for advanced ranking.

Random sampling for exploratory analysis.

How to run:

Create the database and tables in MySQL.

Import both CSV datasets.

Execute queries from the provided script.

This project serves as a practical SQL portfolio piece, demonstrating both basic and advanced database querying skills while uncovering fascinating Olympic trends.
