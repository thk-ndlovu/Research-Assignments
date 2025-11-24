SELECT *
FROM [dbo].[Team_Stats];

--1. View the first 100 rows of the dataset to understand its structure.
SELECT TOP 100 *
FROM [dbo].[Team_Stats];

--2. Count the total number of players in the dataset.

SELECT COUNT(*) AS TotalPlayers
FROM [dbo].[Team_Stats];

--3. List all unique teams in the league.
SELECT DISTINCT Team
FROM [dbo].[Team_Stats]

--4. Count how many players are in each team.
SELECT Team,
       COUNT(date_of_birth) AS PlayerCount
FROM [dbo].[Team_Stats]
GROUP BY Team
ORDER BY PlayerCount DESC;

--5. Identify the top 10 players with the most goals.
SELECT TOP 10
    player_name,
    SUM(CAST(goals AS INT)) AS TotalGoals,
    SUM(CAST(matches_played AS INT)) AS TotalMatches
FROM [dbo].[Team_Stats]
GROUP BY player_name
ORDER BY TotalGoals DESC;

--6. Find the average salary for players in each team.
SELECT 
    Team,
    AVG(CAST(average_salary_zar AS DECIMAL(18,2))) AS AverageSalary
FROM [dbo].[Team_Stats]
GROUP BY Team;

--7. Retrieve the top 10 players with the highest market value.
SELECT TOP 10
    player_name,
    CAST(market_value_zar AS DECIMAL(18,2)) AS MarketValue
FROM [dbo].[Team_Stats]
ORDER BY CAST(market_value_zar AS DECIMAL(18,2)) DESC;

--8. Calculate the average passing accuracy for each position.
SELECT 
    position,
    AVG(CAST(passing_accuracy AS DECIMAL(5,2))) AS AveragePassingAccuracy
FROM [dbo].[Team_Stats]
GROUP BY position;

--9. Compare shot accuracy with goals to find correlations.
SELECT 
    CAST(shot_accuracy AS DECIMAL(5,2)) AS ShotAccuracy,
    CAST(goals AS INT) AS Goals
FROM [dbo].[Team_Stats];

--10. Compute total goals and assists for each team.
SELECT 
    team,
    SUM(CAST(goals AS INT)) AS TotalGoals,
    SUM(CAST(assists AS INT)) AS TotalAssists
FROM [dbo].[Team_Stats]
GROUP BY team
ORDER BY TotalGoals DESC;

--11. Count players by their marital status.
SELECT 
    marital_status,
    COUNT(*) AS PlayerCount
FROM [dbo].[Team_Stats]
GROUP BY marital_status
ORDER BY PlayerCount DESC;

--12. Count players by nationality.
SELECT 
    nationality,
    COUNT(*) AS PlayerCount
FROM [dbo].[Team_Stats]
GROUP BY nationality
ORDER BY PlayerCount DESC;

--13. Find average market value grouped by nationality.
SELECT 
    nationality,
    AVG(CAST(market_value_zar AS DECIMAL(18,2))) AS AverageMarketValue
FROM [dbo].[Team_Stats]
GROUP BY nationality
ORDER BY AverageMarketValue DESC;


--14. Determine how many player contracts end in each year.
SELECT 
    YEAR(contract_end_year) AS ContractEndYear,
    COUNT(*) AS PlayerCount
FROM [dbo].[Team_Stats]
GROUP BY YEAR(contract_end_year)
ORDER BY ContractEndYear;

--15. Identify players whose contracts end next year.
SELECT 
    player_name,
    contract_end_year
FROM [dbo].[Team_Stats]
WHERE YEAR(contract_end_year) = YEAR(GETDATE()) + 1
ORDER BY contract_end_year;

--16. Summarize the number of players by injury status.
SELECT 
    injury_status,
    COUNT(*) AS PlayerCount
FROM [dbo].[Team_Stats]
GROUP BY injury_status
ORDER BY PlayerCount DESC;

--17. Calculate goals per match ratio for each player.
SELECT 
    player_name,
    CAST(goals AS FLOAT) / NULLIF(CAST(matches_played AS FLOAT), 0) AS GoalsPerMatch
FROM [dbo].[Team_Stats]
ORDER BY GoalsPerMatch DESC;

--18. Count how many players are managed by each agent.
SELECT 
    agent,
    COUNT(*) AS PlayerCount
FROM [dbo].[Team_Stats]
GROUP BY agent
ORDER BY PlayerCount DESC;
--19. Calculate average height and weight by player position.
SELECT 
    position,
    AVG(CAST(height_cm AS DECIMAL(5,2))) AS AverageHeight,
    AVG(CAST(weight_kg AS DECIMAL(5,2))) AS AverageWeight
FROM [dbo].[Team_Stats]
GROUP BY position
ORDER BY position;
--20. Identify players with the highest combined goals and assists.
SELECT 
    player_name,
    CAST(goals AS INT) + CAST(assists AS INT) AS TotalContribution
FROM [dbo].[Team_Stats]
ORDER BY TotalContribution DESC;