-- CrickMetrics - PostgreSQL Database Schema
-- Pure PostgreSQL - NO Drizzle, NO ORM
-- 15 Tables for Cricket League Management with Role-Based Access Control

-- Create database
CREATE DATABASE IF NOT EXISTS crickmetrics;

-- Connect to database
\c crickmetrics;

-- 0. Users Table (Role-Based Access Control)
CREATE TABLE IF NOT EXISTS Users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL CHECK (role IN ('admin', 'user')),
    email VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 1. Players Table
CREATE TABLE IF NOT EXISTS Players (
    player_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    nationality VARCHAR(50),
    role VARCHAR(50),
    date_of_birth DATE,
    jersey_number INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Teams Table
CREATE TABLE IF NOT EXISTS Teams (
    team_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    owner VARCHAR(100),
    home_ground VARCHAR(100),
    budget BIGINT,
    founded_year INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3. Seasons Table
CREATE TABLE IF NOT EXISTS Seasons (
    season_id SERIAL PRIMARY KEY,
    year INT NOT NULL UNIQUE,
    start_date DATE,
    end_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 4. Venues Table
CREATE TABLE IF NOT EXISTS Venues (
    venue_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    city VARCHAR(50),
    capacity INT,
    country VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 5. Matches Table
CREATE TABLE IF NOT EXISTS Matches (
    match_id SERIAL PRIMARY KEY,
    season_id INT NOT NULL,
    team1_id INT NOT NULL,
    team2_id INT NOT NULL,
    venue_id INT NOT NULL,
    match_date TIMESTAMP,
    result VARCHAR(100),
    winning_team_id INT,
    team1_score INT,
    team2_score INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (season_id) REFERENCES Seasons(season_id),
    FOREIGN KEY (team1_id) REFERENCES Teams(team_id),
    FOREIGN KEY (team2_id) REFERENCES Teams(team_id),
    FOREIGN KEY (venue_id) REFERENCES Venues(venue_id),
    FOREIGN KEY (winning_team_id) REFERENCES Teams(team_id)
);

-- 6. Batting Stats Table
CREATE TABLE IF NOT EXISTS Batting_Stats (
    batting_stats_id SERIAL PRIMARY KEY,
    match_id INT NOT NULL,
    player_id INT NOT NULL,
    runs_scored INT,
    balls_faced INT,
    fours INT,
    sixes INT,
    strike_rate DECIMAL(5, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (match_id) REFERENCES Matches(match_id),
    FOREIGN KEY (player_id) REFERENCES Players(player_id)
);

-- 7. Bowling Stats Table
CREATE TABLE IF NOT EXISTS Bowling_Stats (
    bowling_stats_id SERIAL PRIMARY KEY,
    match_id INT NOT NULL,
    player_id INT NOT NULL,
    overs_bowled DECIMAL(3, 1),
    wickets_taken INT,
    runs_conceded INT,
    economy_rate DECIMAL(5, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (match_id) REFERENCES Matches(match_id),
    FOREIGN KEY (player_id) REFERENCES Players(player_id)
);

-- 8. Career Batting Table
CREATE TABLE IF NOT EXISTS Career_Batting (
    career_batting_id SERIAL PRIMARY KEY,
    player_id INT NOT NULL UNIQUE,
    total_runs INT DEFAULT 0,
    total_matches INT DEFAULT 0,
    average DECIMAL(6, 2),
    strike_rate DECIMAL(5, 2),
    highest_score INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (player_id) REFERENCES Players(player_id)
);

-- 9. Career Bowling Table
CREATE TABLE IF NOT EXISTS Career_Bowling (
    career_bowling_id SERIAL PRIMARY KEY,
    player_id INT NOT NULL UNIQUE,
    total_wickets INT DEFAULT 0,
    total_matches INT DEFAULT 0,
    economy_rate DECIMAL(5, 2),
    best_figures VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (player_id) REFERENCES Players(player_id)
);

-- 10. Points Table
CREATE TABLE IF NOT EXISTS Points_Table (
    points_table_id SERIAL PRIMARY KEY,
    season_id INT NOT NULL,
    team_id INT NOT NULL,
    matches_played INT DEFAULT 0,
    wins INT DEFAULT 0,
    losses INT DEFAULT 0,
    points INT DEFAULT 0,
    net_run_rate DECIMAL(6, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (season_id) REFERENCES Seasons(season_id),
    FOREIGN KEY (team_id) REFERENCES Teams(team_id),
    UNIQUE(season_id, team_id)
);

-- 11. Auctions Table
CREATE TABLE IF NOT EXISTS Auctions (
    auction_id SERIAL PRIMARY KEY,
    season_id INT NOT NULL,
    auction_date DATE,
    total_budget BIGINT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (season_id) REFERENCES Seasons(season_id)
);

-- 12. Contracts Table
CREATE TABLE IF NOT EXISTS Contracts (
    contract_id SERIAL PRIMARY KEY,
    player_id INT NOT NULL,
    team_id INT NOT NULL,
    season_id INT NOT NULL,
    contract_value BIGINT,
    start_date DATE,
    end_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (player_id) REFERENCES Players(player_id),
    FOREIGN KEY (team_id) REFERENCES Teams(team_id),
    FOREIGN KEY (season_id) REFERENCES Seasons(season_id)
);

-- 13. Awards Table
CREATE TABLE IF NOT EXISTS Awards (
    award_id SERIAL PRIMARY KEY,
    player_id INT NOT NULL,
    award_name VARCHAR(100),
    season_id INT,
    award_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (player_id) REFERENCES Players(player_id),
    FOREIGN KEY (season_id) REFERENCES Seasons(season_id)
);

-- 14. Team Season Participation Table
CREATE TABLE IF NOT EXISTS Team_Season_Participation (
    participation_id SERIAL PRIMARY KEY,
    team_id INT NOT NULL,
    season_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (team_id) REFERENCES Teams(team_id),
    FOREIGN KEY (season_id) REFERENCES Seasons(season_id),
    UNIQUE(team_id, season_id)
);

-- Create indexes for performance
CREATE INDEX idx_matches_season ON Matches(season_id);
CREATE INDEX idx_matches_team1 ON Matches(team1_id);
CREATE INDEX idx_matches_team2 ON Matches(team2_id);
CREATE INDEX idx_batting_stats_match ON Batting_Stats(match_id);
CREATE INDEX idx_batting_stats_player ON Batting_Stats(player_id);
CREATE INDEX idx_bowling_stats_match ON Bowling_Stats(match_id);
CREATE INDEX idx_bowling_stats_player ON Bowling_Stats(player_id);
CREATE INDEX idx_points_table_season ON Points_Table(season_id);
CREATE INDEX idx_contracts_player ON Contracts(player_id);
CREATE INDEX idx_contracts_team ON Contracts(team_id);
CREATE INDEX idx_users_username ON Users(username);

-- Done
\echo 'Database schema created successfully with role-based access control!'
