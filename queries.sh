#!/bin/bash

# Connect ke database worldcup
PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"

# 1. Total gol oleh tim pemenang
echo "Total number of goals in all games from winning teams:"
echo "$($PSQL "SELECT SUM(winner_goals) FROM games;")"

# 2. Total gol dari kedua tim
echo -e "\nTotal number of goals in all games from both teams combined:"
echo "$($PSQL "SELECT SUM(winner_goals + opponent_goals) FROM games;")"

# 3. Rata-rata gol tim pemenang (tanpa pembulatan)
echo -e "\nAverage number of goals in all games from the winning teams:"
echo "$($PSQL "SELECT AVG(winner_goals) FROM games;")"

# 4. Rata-rata gol tim pemenang dibulatkan dua desimal
echo -e "\nAverage number of goals in all games from the winning teams rounded to two decimal places:"
echo "$($PSQL "SELECT ROUND(AVG(winner_goals)::numeric,2) FROM games;")"

# 5. Rata-rata gol dari kedua tim (tanpa pembulatan)
echo -e "\nAverage number of goals in all games from both teams:"
echo "$($PSQL "SELECT AVG(winner_goals + opponent_goals) FROM games;")"

# 6. Gol maksimum oleh satu tim dalam satu pertandingan
echo -e "\nMost goals scored in a single game by one team:"
echo "$($PSQL "SELECT MAX(GREATEST(winner_goals, opponent_goals)) FROM games;")"

# 7. Banyak pertandingan dimana pemenang mencetak >2 gol
echo -e "\nNumber of games where the winning team scored more than two goals:"
echo "$($PSQL "SELECT COUNT(*) FROM games WHERE winner_goals > 2;")"

# 8. Pemenang turnamen 2018
echo -e "\nWinner of the 2018 tournament team name:"
echo "$($PSQL "SELECT t.name FROM games g JOIN teams t ON g.winner_id=t.team_id WHERE g.round='Final' AND g.year=2018;")"

# 9. List tim yang bermain di 'Eighth-Final' 2014
echo -e "\nList of teams who played in the 2014 'Eighth-Final' round:"
echo "$($PSQL "SELECT DISTINCT t.name FROM teams t JOIN games g ON t.team_id=g.winner_id OR t.team_id=g.opponent_id WHERE g.round='Eighth-Final' AND g.year=2014 ORDER BY t.name;")"

# 10. List nama tim pemenang unik
echo -e "\nList of unique winning team names in the whole data set:"
echo "$($PSQL "SELECT DISTINCT t.name FROM teams t JOIN games g ON t.team_id=g.winner_id ORDER BY t.name;")"

# 11. Tahun dan nama tim juara
echo -e "\nYear and team name of all the champions:"
echo "$($PSQL "SELECT g.year||'|'||t.name FROM games g JOIN teams t ON g.winner_id=t.team_id WHERE g.round='Final' ORDER BY g.year;")"

# 12. List tim yang namanya mulai dengan 'Co'
echo -e "\nList of teams that start with 'Co':"
echo "$($PSQL "SELECT name FROM teams WHERE name LIKE 'Co%';")"
