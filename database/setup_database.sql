-- CrickMetrics - PostgreSQL Database Setup
-- Includes Schema and Pre-seeded Data

-- 1. Create Tables
CREATE TABLE IF NOT EXISTS Users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL CHECK (role IN ('admin', 'user')),
    email VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS Players (
    player_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    nationality VARCHAR(50),
    role VARCHAR(50),
    date_of_birth DATE,
    jersey_number INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS Teams (
    team_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    owner VARCHAR(100),
    home_ground VARCHAR(100),
    budget BIGINT,
    founded_year INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS Seasons (
    season_id SERIAL PRIMARY KEY,
    year INT NOT NULL UNIQUE,
    start_date DATE,
    end_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS Venues (
    venue_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    city VARCHAR(50),
    capacity INT,
    country VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS Matches (
    match_id SERIAL PRIMARY KEY,
    season_id INT REFERENCES Seasons(season_id),
    team1_id INT REFERENCES Teams(team_id),
    team2_id INT REFERENCES Teams(team_id),
    venue_id INT REFERENCES Venues(venue_id),
    match_date TIMESTAMP,
    result VARCHAR(100),
    winning_team_id INT REFERENCES Teams(team_id),
    team1_score INT,
    team2_score INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS Points_Table (
    points_table_id SERIAL PRIMARY KEY,
    season_id INT REFERENCES Seasons(season_id),
    team_id INT REFERENCES Teams(team_id),
    matches_played INT DEFAULT 0,
    wins INT DEFAULT 0,
    losses INT DEFAULT 0,
    points INT DEFAULT 0,
    net_run_rate DECIMAL(6, 2),
    UNIQUE(season_id, team_id)
);

CREATE TABLE IF NOT EXISTS Auctions (
    auction_id SERIAL PRIMARY KEY,
    season_id INT REFERENCES Seasons(season_id),
    auction_date DATE,
    total_budget BIGINT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Seed Data
-- Passwords are SHA256 hashes of 'admin123' and 'user123'
INSERT INTO Users (username, password, role, email) VALUES 
('admin', '240be518fabd2724ddb6f0403f5d5d67144a3c9517c2062e44e68a0e7a37a93b', 'admin', 'admin@crickmetrics.com'),
('user', '5b722b307fce6c944905271a10288a67d4df9944d689c1d129944d0c59e49e7f', 'user', 'user@crickmetrics.com')
ON CONFLICT (username) DO NOTHING;

INSERT INTO Seasons (year, start_date, end_date) VALUES 
(2024, '2024-02-17', '2024-03-18'),
(2023, '2023-02-13', '2023-03-18')
ON CONFLICT (year) DO NOTHING;

INSERT INTO Teams (name, owner, home_ground, budget, founded_year) VALUES 
('Lahore Qalandars', 'Fawad Rana', 'Gaddafi Stadium', 1200000, 2015),
('Karachi Kings', 'Salman Iqbal', 'National Stadium', 1100000, 2015),
('Islamabad United', 'Ali Naqvi', 'Rawalpindi Stadium', 1150000, 2015),
('Peshawar Zalmi', 'Javed Afridi', 'Arbab Niaz Stadium', 1050000, 2015),
('Multan Sultans', 'Ali Khan Tareen', 'Multan Cricket Stadium', 1000000, 2018),
('Quetta Gladiators', 'Nadeem Omar', 'Bugti Stadium', 950000, 2015)
ON CONFLICT (name) DO NOTHING;

INSERT INTO Venues (name, city, capacity, country) VALUES 
('Gaddafi Stadium', 'Lahore', 27000, 'Pakistan'),
('National Stadium', 'Karachi', 34000, 'Pakistan'),
('Rawalpindi Stadium', 'Rawalpindi', 15000, 'Pakistan'),
('Multan Stadium', 'Multan', 30000, 'Pakistan')
ON CONFLICT (name) DO NOTHING;

INSERT INTO Players (name, nationality, role, date_of_birth, jersey_number) VALUES 
('Babar Azam', 'Pakistan', 'Batsman', '1994-10-15', 56),
('Shaheen Afridi', 'Pakistan', 'Bowler', '2000-04-06', 10),
('Mohammad Rizwan', 'Pakistan', 'Wicket-keeper', '1992-06-01', 16),
('Shadab Khan', 'Pakistan', 'All-rounder', '1998-10-04', 7),
('Fakhar Zaman', 'Pakistan', 'Batsman', '1990-04-10', 39),
('Rashid Khan', 'Afghanistan', 'Bowler', '1998-09-20', 19)
ON CONFLICT DO NOTHING;

INSERT INTO Auctions (season_id, auction_date, total_budget) VALUES 
(1, '2023-12-15', 5000000),
(2, '2022-12-15', 4500000)
ON CONFLICT DO NOTHING;

INSERT INTO Matches (season_id, team1_id, team2_id, venue_id, match_date, result, winning_team_id, team1_score, team2_score) VALUES 
(1, 1, 2, 1, '2024-02-17 19:00:00', 'Lahore Qalandars won by 8 wickets', 1, 175, 176),
(1, 3, 4, 3, '2024-02-18 14:00:00', 'Islamabad United won by 5 runs', 3, 188, 183)
ON CONFLICT DO NOTHING;

INSERT INTO Points_Table (season_id, team_id, matches_played, wins, losses, points, net_run_rate) VALUES 
(1, 1, 1, 1, 0, 2, 0.54),
(1, 2, 1, 0, 1, 0, -0.54),
(1, 3, 1, 1, 0, 2, 0.25),
(1, 4, 1, 0, 1, 0, -0.25)
ON CONFLICT DO NOTHING;
