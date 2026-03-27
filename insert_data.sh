#! /bin/bash

# Define PSQL command
PSQL="psql --username=freecodecamp --dbname=worldcup --no-align --tuples-only -c"

# TRUNCATE TABLES
echo -e "\nTRUNCATING TABLES..."
$PSQL "TRUNCATE TABLE games, teams RESTART IDENTITY CASCADE;"

# INSERT TEAMS
echo "Inserting teams..."
$PSQL "INSERT INTO teams(name) VALUES
('France'),('Croatia'),('Belgium'),('England'),('Russia'),('Sweden'),
('Brazil'),('Uruguay'),('Colombia'),('Switzerland'),('Japan'),('Mexico'),
('Denmark'),('Spain'),('Portugal'),('Argentina'),('Germany'),
('Netherlands'),('Costa Rica'),('Chile'),('Nigeria'),('Algeria'),('Greece'),
('United States');"

# INSERT GAMES
echo "Inserting games..."
$PSQL "INSERT INTO games(year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES
(2018,'Final',1,2,4,2),
(2018,'Third Place',3,4,2,0),
(2018,'Semi-Final',2,4,2,1),
(2018,'Semi-Final',1,3,1,0),
(2018,'Quarter-Final',2,5,3,2),
(2018,'Quarter-Final',4,6,2,0),
(2018,'Quarter-Final',3,7,2,1),
(2018,'Quarter-Final',1,8,2,0),
(2018,'Eighth-Final',4,9,2,1),
(2018,'Eighth-Final',6,10,1,0),
(2018,'Eighth-Final',3,11,3,2),
(2018,'Eighth-Final',7,12,2,0),
(2018,'Eighth-Final',2,13,2,1),
(2018,'Eighth-Final',5,14,2,1),
(2018,'Eighth-Final',8,15,2,1),
(2018,'Eighth-Final',1,16,4,3),
(2014,'Final',17,16,1,0),
(2014,'Third Place',18,7,3,0),
(2014,'Semi-Final',16,18,1,0),
(2014,'Semi-Final',17,7,7,1),
(2014,'Quarter-Final',18,19,1,0),
(2014,'Quarter-Final',16,3,1,0),
(2014,'Quarter-Final',7,9,2,1),
(2014,'Quarter-Final',17,1,1,0),
(2014,'Eighth-Final',7,20,2,1),
(2014,'Eighth-Final',9,8,2,0),
(2014,'Eighth-Final',1,21,2,0),
(2014,'Eighth-Final',17,22,2,1),
(2014,'Eighth-Final',18,10,2,1),
(2014,'Eighth-Final',19,23,2,1),
(2014,'Eighth-Final',16,24,1,0),
(2014,'Eighth-Final',3,12,2,1);"

echo "Data inserted successfully!"

# QUERIES
echo -e "\nTotal number of goals in all games from winning teams:"
echo "$($PSQL "SELECT SUM(winner_goals) FROM games;")"

echo -e "\nTotal number of goals in all games from both teams combined:"
echo "$($PSQL "SELECT SUM(winner_goals + opponent_goals) FROM games;")"

echo -e "\nAverage number of goals in all games from the winning teams:"
echo "$($PSQL "SELECT AVG(winner_goals) FROM games;")"

echo -e "\nAverage number of goals in all games from the winning teams rounded to two decimal places:"
echo "$($PSQL "SELECT ROUND(AVG(winner_goals),2) FROM games;")"

echo -e "\nAverage number of goals in all games from both teams:"
echo "$($PSQL "SELECT AVG(winner_goals + opponent_goals) FROM games;")"

echo -e "\nMost goals scored in a single game by one team:"
echo "$($PSQL "SELECT MAX(GREATEST(winner_goals, opponent_goals)) FROM games;")"

echo -e "\nNumber of games where the winning team scored more than two goals:"
echo "$($PSQL "SELECT COUNT(*) FROM games WHERE winner_goals > 2;")"

echo -e "\nWinner of the 2018 tournament team name:"
echo "$($PSQL "SELECT t.name FROM games g JOIN teams t ON g.winner_id = t.team_id WHERE g.round='Final' AND g.year=2018;")"

echo -e "\nList of teams who played in the 2014 'Eighth-Final' round:"
echo "$($PSQL "SELECT t.name FROM games g JOIN teams t ON g.winner_id = t.team_id WHERE g.year=2014 AND g.round='Eighth-Final' 
UNION 
SELECT t.name FROM games g JOIN teams t ON g.opponent_id = t.team_id WHERE g.year=2014 AND g.round='Eighth-Final'
ORDER BY name;")"

echo -e "\nList of unique winning team names in the whole data set:"
echo "$($PSQL "SELECT DISTINCT t.name FROM games g JOIN teams t ON g.winner_id = t.team_id ORDER BY t.name;")"

echo -e "\nYear and team name of all the champions:"
echo "$($PSQL "SELECT g.year, t.name FROM games g JOIN teams t ON g.winner_id = t.team_id WHERE g.round='Final' ORDER BY g.year;")"

echo -e "\nList of teams that start with 'Co':"
echo "$($PSQL "SELECT name FROM teams WHERE name LIKE 'Co%';")"