-- CrickMetrics - Sample PSL Data with Role-Based Users
-- Default users: admin / admin123 and user / user123

-- Insert Sample Users (passwords are SHA256 hashed)
-- Admin user: admin / admin123 (hash: 8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918)
-- Regular user: user / user123 (hash: 60303ae22b998861bce3b28f33eec1be758a213c86c93c076dbe9f558c11c752)
INSERT INTO Users (username, password, role, email) VALUES
('admin', '8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918', 'admin', 'admin@crickmetrics.com'),
('user', '60303ae22b998861bce3b28f33eec1be758a213c86c93c076dbe9f558c11c752', 'user', 'user@crickmetrics.com');

-- Insert Seasons
INSERT INTO Seasons (year, start_date, end_date) VALUES
(2016, '2016-02-04', '2016-03-25'),
(2017, '2017-02-09', '2017-03-25'),
(2018, '2018-02-22', '2018-03-25'),
(2019, '2019-02-14', '2019-03-17'),
(2020, '2020-02-20', '2020-03-17'),
(2021, '2021-02-20', '2021-03-22'),
(2022, '2022-01-27', '2022-02-27'),
(2023, '2023-02-13', '2023-03-19'),
(2024, '2024-02-18', '2024-03-24');

-- Insert Teams
INSERT INTO Teams (name, owner, home_ground, budget, founded_year) VALUES
('Karachi Kings', 'Salman Iqbal', 'National Stadium Karachi', 20000000, 2016),
('Lahore Qalandars', 'Faisal Masood', 'Gaddafi Stadium Lahore', 20000000, 2016),
('Islamabad United', 'Javed Afridi', 'Rawalpindi Cricket Stadium', 20000000, 2016),
('Peshawar Zalmi', 'Javed Afridi', 'Arbab Niaz Stadium Peshawar', 20000000, 2016),
('Multan Sultans', 'Ali Tareen', 'Multan Cricket Stadium', 20000000, 2017),
('Quetta Gladiators', 'Nadeem Omar', 'Bugti Stadium Quetta', 20000000, 2016);

-- Insert Venues
INSERT INTO Venues (name, city, capacity, country) VALUES
('National Stadium Karachi', 'Karachi', 34000, 'Pakistan'),
('Gaddafi Stadium Lahore', 'Lahore', 27000, 'Pakistan'),
('Rawalpindi Cricket Stadium', 'Rawalpindi', 6500, 'Pakistan'),
('Arbab Niaz Stadium Peshawar', 'Peshawar', 20000, 'Pakistan'),
('Multan Cricket Stadium', 'Multan', 30000, 'Pakistan'),
('Bugti Stadium Quetta', 'Quetta', 15000, 'Pakistan'),
('Sheikh Zayed Stadium Abu Dhabi', 'Abu Dhabi', 5000, 'UAE'),
('Dubai International Cricket Stadium', 'Dubai', 25000, 'UAE');

-- Insert Players
INSERT INTO Players (name, nationality, role, date_of_birth, jersey_number) VALUES
('Babar Azam', 'Pakistan', 'Batsman', '1994-10-15', 15),
('Shaheen Shah Afridi', 'Pakistan', 'Bowler', '1998-04-06', 20),
('Mohammad Rizwan', 'Pakistan', 'Wicketkeeper', '1992-06-01', 33),
('Fakhar Zaman', 'Pakistan', 'Batsman', '1991-04-05', 11),
('Hasan Ali', 'Pakistan', 'Bowler', '1993-08-02', 22),
('Rashid Khan', 'Afghanistan', 'All-rounder', '1998-09-20', 19),
('Shadab Khan', 'Pakistan', 'All-rounder', '1998-10-04', 25),
('Iftikhar Ahmed', 'Pakistan', 'Batsman', '1990-09-13', 14),
('Imad Wasim', 'Pakistan', 'All-rounder', '1992-12-02', 8),
('Amir Yamin', 'Pakistan', 'Bowler', '1996-03-20', 30),
('Kamran Akmal', 'Pakistan', 'Wicketkeeper', '1982-01-13', 7),
('Hafeez Muhammad', 'Pakistan', 'All-rounder', '1980-08-17', 33),
('Saim Ayub', 'Pakistan', 'Batsman', '2002-01-10', 16),
('Naseem Shah', 'Pakistan', 'Bowler', '2002-04-15', 18),
('Usman Khawaja', 'Australia', 'Batsman', '1986-12-09', 4),
('Colin Munro', 'New Zealand', 'Batsman', '1987-03-12', 5),
('Faf du Plessis', 'South Africa', 'Batsman', '1984-07-13', 10),
('Liam Livingstone', 'England', 'All-rounder', '1992-08-04', 23),
('Alex Hales', 'England', 'Batsman', '1989-01-14', 9),
('Rassie van der Dussen', 'South Africa', 'Batsman', '1987-02-28', 17),
('Shoaib Malik', 'Pakistan', 'All-rounder', '1982-02-01', 12),
('Sarfaraz Ahmed', 'Pakistan', 'Wicketkeeper', '1989-05-22', 6),
('Khushdil Shah', 'Pakistan', 'Batsman', '1996-06-03', 24),
('Azam Khan', 'Pakistan', 'Wicketkeeper', '1998-10-10', 29);

-- Insert Team-Season Participation
INSERT INTO Team_Season_Participation (team_id, season_id) VALUES
(1, 1), (1, 2), (1, 3), (1, 4), (1, 5), (1, 6), (1, 7), (1, 8), (1, 9),
(2, 1), (2, 2), (2, 3), (2, 4), (2, 5), (2, 6), (2, 7), (2, 8), (2, 9),
(3, 1), (3, 2), (3, 3), (3, 4), (3, 5), (3, 6), (3, 7), (3, 8), (3, 9),
(4, 1), (4, 2), (4, 3), (4, 4), (4, 5), (4, 6), (4, 7), (4, 8), (4, 9),
(5, 3), (5, 4), (5, 5), (5, 6), (5, 7), (5, 8), (5, 9),
(6, 1), (6, 2), (6, 3), (6, 4), (6, 5), (6, 6), (6, 7), (6, 8), (6, 9);

-- Insert Auctions
INSERT INTO Auctions (season_id, auction_date, total_budget) VALUES
(1, '2016-01-20', 120000000),
(2, '2017-01-15', 120000000),
(3, '2018-01-10', 120000000),
(4, '2019-01-18', 120000000),
(5, '2020-01-19', 120000000),
(6, '2021-01-17', 120000000),
(7, '2022-01-10', 120000000),
(8, '2023-01-15', 120000000),
(9, '2024-01-12', 120000000);

-- Insert Contracts
INSERT INTO Contracts (player_id, team_id, season_id, contract_value, start_date, end_date) VALUES
(1, 1, 9, 2500000, '2024-02-18', '2024-03-24'),
(2, 2, 9, 2200000, '2024-02-18', '2024-03-24'),
(3, 5, 9, 2000000, '2024-02-18', '2024-03-24'),
(4, 2, 9, 1500000, '2024-02-18', '2024-03-24'),
(5, 3, 9, 1200000, '2024-02-18', '2024-03-24'),
(6, 4, 9, 1800000, '2024-02-18', '2024-03-24'),
(7, 3, 9, 1000000, '2024-02-18', '2024-03-24'),
(8, 6, 9, 800000, '2024-02-18', '2024-03-24'),
(9, 2, 9, 900000, '2024-02-18', '2024-03-24'),
(10, 4, 9, 700000, '2024-02-18', '2024-03-24');

-- Insert Matches
INSERT INTO Matches (season_id, team1_id, team2_id, venue_id, match_date, result, winning_team_id, team1_score, team2_score) VALUES
(9, 1, 2, 1, '2024-02-18 18:00', 'Completed', 1, 156, 148),
(9, 3, 4, 3, '2024-02-19 18:00', 'Completed', 3, 172, 165),
(9, 5, 6, 5, '2024-02-20 18:00', 'Completed', 5, 168, 152),
(9, 2, 3, 2, '2024-02-21 18:00', 'Completed', 2, 175, 170),
(9, 4, 6, 4, '2024-02-22 18:00', 'Completed', 4, 182, 160),
(9, 1, 5, 1, '2024-02-23 18:00', 'Completed', 5, 145, 150),
(9, 2, 4, 2, '2024-02-24 18:00', 'Completed', 2, 165, 158),
(9, 3, 6, 3, '2024-02-25 18:00', 'Completed', 3, 178, 162),
(9, 1, 4, 1, '2024-02-26 18:00', 'Completed', 4, 152, 155),
(9, 2, 5, 2, '2024-02-27 18:00', 'Completed', 5, 160, 165);

-- Insert Batting Stats
INSERT INTO Batting_Stats (match_id, player_id, runs_scored, balls_faced, fours, sixes, strike_rate) VALUES
(1, 1, 68, 45, 8, 2, 151.11),
(1, 4, 52, 38, 6, 1, 136.84),
(2, 3, 75, 52, 9, 2, 144.23),
(2, 6, 48, 35, 5, 1, 137.14),
(3, 5, 62, 48, 7, 2, 129.17),
(4, 4, 81, 55, 10, 2, 147.27),
(5, 6, 72, 50, 8, 3, 144.00),
(6, 1, 58, 42, 7, 1, 138.10),
(7, 2, 65, 48, 8, 2, 135.42),
(8, 3, 78, 54, 9, 3, 144.44);

-- Insert Bowling Stats
INSERT INTO Bowling_Stats (match_id, player_id, overs_bowled, wickets_taken, runs_conceded, economy_rate) VALUES
(1, 2, 4, 2, 28, 7.00),
(1, 5, 4, 1, 32, 8.00),
(2, 5, 4, 2, 26, 6.50),
(2, 10, 4, 1, 35, 8.75),
(3, 10, 4, 2, 30, 7.50),
(4, 2, 4, 3, 24, 6.00),
(5, 6, 4, 2, 28, 7.00),
(6, 5, 4, 1, 34, 8.50),
(7, 2, 4, 2, 31, 7.75),
(8, 10, 4, 2, 29, 7.25);

-- Insert Career Batting Stats
INSERT INTO Career_Batting (player_id, total_runs, total_matches, average, strike_rate, highest_score) VALUES
(1, 2850, 45, 63.33, 142.50, 98),
(2, 1250, 38, 32.89, 128.50, 68),
(3, 3200, 52, 61.54, 145.00, 102),
(4, 2100, 42, 50.00, 135.50, 81),
(5, 1800, 35, 51.43, 132.00, 75),
(6, 2600, 48, 54.17, 138.00, 89),
(7, 1500, 40, 37.50, 125.00, 62),
(8, 1200, 30, 40.00, 130.00, 58),
(9, 1600, 38, 42.11, 128.00, 72),
(10, 950, 28, 33.93, 120.00, 45);

-- Insert Career Bowling Stats
INSERT INTO Career_Bowling (player_id, total_wickets, total_matches, economy_rate, best_figures) VALUES
(2, 58, 45, 7.25, '3/24'),
(5, 42, 35, 7.80, '2/26'),
(6, 48, 48, 7.50, '3/22'),
(7, 35, 40, 7.90, '2/28'),
(10, 38, 28, 7.65, '2/29'),
(9, 32, 38, 7.40, '2/31'),
(11, 28, 32, 7.85, '2/35'),
(12, 25, 30, 7.70, '2/32'),
(13, 22, 28, 7.55, '2/28'),
(14, 20, 25, 7.80, '2/30');

-- Insert Awards
INSERT INTO Awards (player_id, award_name, season_id, award_date) VALUES
(1, 'Player of the Tournament', 9, '2024-03-24'),
(2, 'Best Bowler', 9, '2024-03-24'),
(3, 'Most Runs', 9, '2024-03-24'),
(6, 'Best All-rounder', 9, '2024-03-24'),
(4, 'Best Batsman', 9, '2024-03-24'),
(5, 'Most Wickets', 9, '2024-03-24');

-- Insert Points Table
INSERT INTO Points_Table (season_id, team_id, matches_played, wins, losses, points, net_run_rate) VALUES
(9, 5, 8, 6, 2, 12, 0.85),
(9, 3, 8, 5, 3, 10, 0.62),
(9, 2, 8, 5, 3, 10, 0.45),
(9, 4, 8, 4, 4, 8, 0.32),
(9, 1, 8, 3, 5, 6, -0.15),
(9, 6, 8, 2, 6, 4, -0.58);


