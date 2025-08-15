create database athlete;
use athlete;

select * from athlete_events;
select * from noc_regions;

--  Level 1
-- 1. List the first 10 athletes from the dataset.
SELECT 
    *
FROM
    athlete_events
LIMIT 10;

-- 2. Show all unique sports in the Olympics dataset
SELECT DISTINCT
    sport
FROM
    athlete_events;

-- 3. Retrieve all athletes who are from 'India'.
SELECT 
    *
FROM
    athlete_events ae
        JOIN
    noc_regions nr ON ae.noc = nr.noc
WHERE
    nr.region = 'india'; 
    
-- 4. Get all female athletes who participated in the 2016 Summer Olympics.
SELECT 
    *
FROM
    athlete_events
WHERE
    sex = 'f' AND year = 2016
        AND season = 'summer';

-- 5. Show the top 5 oldest athletes
SELECT DISTINCT
    name, age, sport, year
FROM
    athlete_events
ORDER BY age DESC
LIMIT 5;

-- 6. Show all distinct Olympic years.
SELECT DISTINCT
    year
FROM
    athlete_events
ORDER BY year;

-- 7. Find all athletes who are taller than 200 cm.
SELECT 
    *
FROM
    athlete_events
WHERE
    height > 200
ORDER BY height;

-- 8. Show all events in which 'India' participated in 2012.
SELECT DISTINCT
    Event
FROM
    athlete_events ae
        JOIN
    noc_regions nr ON ae.NOC = nr.NOC
WHERE
    nr.region = 'India' AND Year = 2012;

-- 9. List all male athletes under 18 years old.
select * from athlete_events where sex = 'm' and age < 18;

-- 10. Show 5 random athletes.
select * from athlete_events order by rand() limit 5;


--  Level 2
-- 11. Count the number of athletes per sport.
select sport , count( distinct name ) as athlete_count from athlete_events group by sport order by athlete_count desc;

-- 12. Find the number of gold medals won by each country.
SELECT 
    nr.region, COUNT(*) total_gold
FROM
    athlete_events ae
        JOIN
    noc_regions nr ON ae.noc = nr.noc
WHERE
    medal = 'gold'
GROUP BY nr.region
ORDER BY total_gold DESC;

-- 13. List sports that had more than 500 participants.
SELECT 
    sport 'Sport', COUNT(*) 'Total Participants'
FROM
    athlete_events
GROUP BY sport
HAVING COUNT(*) > 500;

-- 14. Find the average age of athletes for each Olympic year.
SELECT 
    year, ROUND(AVG(age), 2) average_age
FROM
    athlete_events
GROUP BY year
ORDER BY year;

-- 15. Show each country’s number of athletes in the 2008 Olympics.
SELECT 
    nr.region, COUNT(DISTINCT ae.name) Athlete_count
FROM
    athlete_events ae
        JOIN
    noc_regions nr ON ae.noc = nr.noc
WHERE
    ae.year = 2008
GROUP BY nr.region
ORDER BY Athlete_count DESC;

-- 16. Count medals by type for each country.
SELECT 
    nr.region,
    SUM(CASE
        WHEN medal = 'gold' THEN 1
        ELSE 0
    END) AS Gold,
    SUM(CASE
        WHEN medal = 'silver' THEN 1
        ELSE 0
    END) AS Silver,
    SUM(CASE
        WHEN medal = 'bronze' THEN 1
        ELSE 0
    END) AS Bronze
FROM
    athlete_events ae
        JOIN
    noc_regions nr ON ae.noc = nr.noc
GROUP BY nr.region
ORDER BY gold DESC;
    
-- 17. Find countries with average athlete age above 30.
SELECT 
    nr.region, AVG(ae.age) average_age
FROM
    athlete_events ae
        JOIN
    noc_regions nr ON ae.noc = nr.noc
GROUP BY nr.region
HAVING average_age > 30;

-- 18. Find the sport with the most female participants.
SELECT 
    sport, COUNT(*) 'Female Count'
FROM
    athlete_events
WHERE
    sex = 'f'
GROUP BY sport
ORDER BY count(*) DESC
limit 1;

-- 19. Find the tallest athlete from each country.
SELECT 
    nr.region, Name, Height
FROM
    athlete_events ae
        JOIN
    noc_regions nr ON ae.NOC = nr.NOC
WHERE
    Height = (SELECT 
            MAX(Height)
        FROM
            athlete_events ae2
        WHERE
            ae2.NOC = ae.NOC);

-- 20. Show number of athletes per season.
SELECT 
    season, COUNT(DISTINCT name) total_athletes
FROM
    athlete_events
GROUP BY season;

--  Level 3
-- 21. List the top 3 athletes by total gold medals won.
SELECT 
    Name, COUNT(*) AS gold_medals
FROM
    athlete_events
WHERE
    Medal = 'Gold'
GROUP BY Name
ORDER BY gold_medals DESC
LIMIT 3;

-- 22. Find athletes who have participated in more than 4 Olympic Games.
SELECT 
    Name, COUNT(DISTINCT Year) AS appearances
FROM
    athlete_events
GROUP BY Name
HAVING appearances > 4
ORDER BY appearances DESC;

-- 23. Find the country with the highest number of distinct sports in the 2016 Olympics.
SELECT 
    nr.region, COUNT(DISTINCT Sport) AS sport_count
FROM
    athlete_events ae
        JOIN
    noc_regions nr ON ae.NOC = nr.NOC
WHERE
    ae.Year = 2016
GROUP BY nr.region
ORDER BY sport_count DESC
LIMIT 1;

-- 24. Using a window function, find the top athlete per year based on gold medals.
SELECT Year, Name, gold_medals FROM ( SELECT Year, Name, COUNT(*) AS gold_medals,
 RANK() OVER (PARTITION BY Year ORDER BY COUNT(*) DESC) AS rnk FROM athlete_events
 WHERE Medal = 'Gold' GROUP BY Year, Name ) t WHERE rnk = 1;

-- 25. Find the average height and weight of gold medalists by sport.
SELECT 
    Sport,
    ROUND(AVG(Height), 2) AS avg_height,
    ROUND(AVG(Weight), 2) AS avg_weight
FROM
    athlete_events
WHERE
    Medal = 'Gold'
GROUP BY Sport
ORDER BY Sport;
 
-- 26. Find athletes who won gold in more than one sport
 SELECT 
    Name, COUNT(DISTINCT Sport) AS sports_count
FROM
    athlete_events
WHERE
    Medal = 'Gold'
GROUP BY Name
HAVING sports_count > 1;
 
-- 28. Find the youngest gold medalist for each sport.
 SELECT 
    Sport, Name, MIN(Age) AS youngest_age
FROM
    athlete_events
WHERE
    Medal = 'Gold'
GROUP BY Sport , Name;

-- 29. Find athletes who participated in both Summer and Winter Olympics.
 SELECT 
    Name
FROM
    athlete_events
GROUP BY Name
HAVING COUNT(DISTINCT Season) = 2;

-- 30. Calculate medal-to-athlete ratio per country.
 SELECT nr.region, round( COUNT(CASE WHEN Medal IS NOT NULL THEN 1 END) * 1.0 /
 COUNT(DISTINCT Name) , 2 ) AS medal_ratio FROM athlete_events ae JOIN noc_regions nr ON
 ae.NOC = nr.NOC GROUP BY nr.region ORDER BY medal_ratio DESC;
