
CREATE DATABASE IF NOT EXISTS CricketTournament
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_0900_ai_ci;

USE CricketTournament;
SET NAMES utf8mb4;


--  SECTION 1: SETUP  (Users, Tournaments, Seasons)

CREATE TABLE Users (
    user_id        INT UNSIGNED     NOT NULL AUTO_INCREMENT,
    username       VARCHAR(50)      NOT NULL,
    email          VARCHAR(100)     NOT NULL,
    password_hash  VARCHAR(255)     NOT NULL,
    role           ENUM('admin','organiser','official','viewer')
                                     NOT NULL DEFAULT 'viewer',
    created_at     TIMESTAMP        NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (user_id),
    UNIQUE KEY uq_users_username (username),
    UNIQUE KEY uq_users_email (email)
) ENGINE = InnoDB;

CREATE TABLE Tournaments (
    tournament_id   INT UNSIGNED    NOT NULL AUTO_INCREMENT,
    created_by      INT UNSIGNED    NOT NULL,
    tournament_name VARCHAR(100)    NOT NULL,
    format          ENUM('T20','ODI','Test','T10','Other')
                                     NOT NULL DEFAULT 'T20',
    start_date      DATE            NOT NULL,
    end_date        DATE            NOT NULL,
    PRIMARY KEY (tournament_id),
    UNIQUE KEY uq_tournaments_name (tournament_name),
    CONSTRAINT fk_tournaments_users FOREIGN KEY (created_by)
        REFERENCES Users (user_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT chk_tournaments_dates CHECK (end_date >= start_date)
) ENGINE = InnoDB;

CREATE TABLE Seasons (
    season_id      INT UNSIGNED     NOT NULL AUTO_INCREMENT,
    tournament_id  INT UNSIGNED     NOT NULL,
    season_label   VARCHAR(20)      NOT NULL,
    start_date     DATE             NOT NULL,
    end_date       DATE             NOT NULL,
    status         ENUM('upcoming','ongoing','completed','cancelled')
                                     NOT NULL DEFAULT 'upcoming',
    PRIMARY KEY (season_id),
    UNIQUE KEY uq_seasons_label (tournament_id, season_label),
    CONSTRAINT fk_seasons_tournaments FOREIGN KEY (tournament_id)
        REFERENCES Tournaments (tournament_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT chk_seasons_dates CHECK (end_date >= start_date)
) ENGINE = InnoDB;


--  SECTION 2: TEAMS AND PEOPLE
--    (Teams, TeamRegistrations, Coaches, Players, PlayerContracts)


CREATE TABLE Teams (
    team_id       INT UNSIGNED   NOT NULL AUTO_INCREMENT,
    team_name     VARCHAR(100)   NOT NULL,
    category      VARCHAR(50)    NOT NULL DEFAULT 'Senior',
    is_active     BOOLEAN        NOT NULL DEFAULT TRUE,
    city          VARCHAR(60)    NULL,
    founded_year  YEAR           NULL,
    PRIMARY KEY (team_id),
    UNIQUE KEY uq_teams_name_category (team_name, category)
) ENGINE = InnoDB;

CREATE TABLE TeamRegistrations (
    registration_id  INT UNSIGNED  NOT NULL AUTO_INCREMENT,
    season_id        INT UNSIGNED  NOT NULL,
    team_id          INT UNSIGNED  NOT NULL,
    registered_on    DATE          NOT NULL,
    status           ENUM('pending','approved','rejected','withdrawn')
                                    NOT NULL DEFAULT 'pending',
    group_name       VARCHAR(20)   NULL,
    PRIMARY KEY (registration_id),
    UNIQUE KEY uq_registrations_season_team (season_id, team_id),
    CONSTRAINT fk_registrations_seasons FOREIGN KEY (season_id)
        REFERENCES Seasons (season_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_registrations_teams FOREIGN KEY (team_id)
        REFERENCES Teams (team_id)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB;

CREATE TABLE Coaches (
    coach_id          INT UNSIGNED NOT NULL AUTO_INCREMENT,
    team_id           INT UNSIGNED NOT NULL,
    full_name         VARCHAR(100) NOT NULL,
    coach_role        VARCHAR(30)  NOT NULL DEFAULT 'head coach',
    experience_years  INT UNSIGNED NULL,
    hired_on          DATE         NULL,
    PRIMARY KEY (coach_id),
    CONSTRAINT fk_coaches_teams FOREIGN KEY (team_id)
        REFERENCES Teams (team_id)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB;

CREATE TABLE Players (
    player_id      INT UNSIGNED  NOT NULL AUTO_INCREMENT,
    full_name      VARCHAR(100)  NOT NULL,
    date_of_birth  DATE          NULL,
    nationality    VARCHAR(50)   NULL,
    playing_role   VARCHAR(30)   NULL,
    batting_style  VARCHAR(20)   NULL,
    bowling_style  VARCHAR(30)   NULL,
    PRIMARY KEY (player_id)
) ENGINE = InnoDB;

CREATE TABLE PlayerContracts (
    contract_id    INT UNSIGNED   NOT NULL AUTO_INCREMENT,
    player_id      INT UNSIGNED   NOT NULL,
    team_id        INT UNSIGNED   NOT NULL,
    jersey_number  TINYINT UNSIGNED NULL,
    start_date     DATE           NOT NULL,
    end_date       DATE           NULL,
    salary         DECIMAL(10,2)  NULL,
    PRIMARY KEY (contract_id),
    UNIQUE KEY uq_contracts_player_team_start (player_id, team_id, start_date),
    CONSTRAINT fk_contracts_players FOREIGN KEY (player_id)
        REFERENCES Players (player_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_contracts_teams FOREIGN KEY (team_id)
        REFERENCES Teams (team_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT chk_contracts_dates CHECK (end_date IS NULL OR end_date > start_date)
) ENGINE = InnoDB;


--  SECTION 3: MATCHES  (Venues, Matches, MatchOfficials, Lineups)


CREATE TABLE Venues (
    venue_id    INT UNSIGNED NOT NULL AUTO_INCREMENT,
    venue_name  VARCHAR(100) NOT NULL,
    city        VARCHAR(60)  NULL,
    country     VARCHAR(60)  NULL,
    capacity    INT UNSIGNED NULL,
    pitch_type  VARCHAR(30)  NULL,
    PRIMARY KEY (venue_id)
) ENGINE = InnoDB;

CREATE TABLE Matches (
    match_id            INT UNSIGNED  NOT NULL AUTO_INCREMENT,
    season_id           INT UNSIGNED  NOT NULL,
    venue_id            INT UNSIGNED  NOT NULL,
    home_team_id        INT UNSIGNED  NOT NULL,
    away_team_id        INT UNSIGNED  NOT NULL,
    match_date          DATETIME      NOT NULL,
    stage               VARCHAR(30)   NOT NULL DEFAULT 'League',
    status              ENUM('scheduled','live','completed','abandoned','postponed')
                                       NOT NULL DEFAULT 'scheduled',
    result_summary      VARCHAR(200)  NULL,
    toss_winner_team_id INT UNSIGNED  NULL,
    toss_decision       ENUM('bat','field') NULL,
    winner_team_id      INT UNSIGNED  NULL,
    PRIMARY KEY (match_id),
    INDEX idx_matches_season_date (season_id, match_date),
    CONSTRAINT fk_matches_seasons FOREIGN KEY (season_id)
        REFERENCES Seasons (season_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_matches_venues FOREIGN KEY (venue_id)
        REFERENCES Venues (venue_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_matches_home_teams FOREIGN KEY (home_team_id)
        REFERENCES Teams (team_id)
        ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT fk_matches_away_teams FOREIGN KEY (away_team_id)
        REFERENCES Teams (team_id)
        ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT fk_matches_toss_teams FOREIGN KEY (toss_winner_team_id)
        REFERENCES Teams (team_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_matches_winner_teams FOREIGN KEY (winner_team_id)
        REFERENCES Teams (team_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT chk_matches_different_teams CHECK (home_team_id <> away_team_id)
) ENGINE = InnoDB;

CREATE TABLE MatchOfficials (
    match_official_id  INT UNSIGNED NOT NULL AUTO_INCREMENT,
    match_id           INT UNSIGNED NOT NULL,
    user_id            INT UNSIGNED NOT NULL,
    official_role      ENUM('umpire','leg_umpire','third_umpire',
                            'match_referee','scorer')
                                     NOT NULL,
    PRIMARY KEY (match_official_id),
    UNIQUE KEY uq_match_officials_match_user (match_id, user_id),
    CONSTRAINT fk_match_officials_matches FOREIGN KEY (match_id)
        REFERENCES Matches (match_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_match_officials_users FOREIGN KEY (user_id)
        REFERENCES Users (user_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB;

CREATE TABLE Lineups (
    lineup_id      INT UNSIGNED      NOT NULL AUTO_INCREMENT,
    match_id       INT UNSIGNED      NOT NULL,
    team_id        INT UNSIGNED      NOT NULL,
    player_id      INT UNSIGNED      NOT NULL,
    is_playing_xi  BOOLEAN           NOT NULL DEFAULT TRUE,
    batting_order  TINYINT UNSIGNED  NULL,
    PRIMARY KEY (lineup_id),
    UNIQUE KEY uq_lineups_match_team_player (match_id, team_id, player_id),
    INDEX idx_lineups_team (team_id),
    CONSTRAINT fk_lineups_matches FOREIGN KEY (match_id)
        REFERENCES Matches (match_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_lineups_teams FOREIGN KEY (team_id)
        REFERENCES Teams (team_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_lineups_players FOREIGN KEY (player_id)
        REFERENCES Players (player_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB;


--  SECTION 4: MATCH EVENTS
--    (Deliveries, Wickets, Penalties, PlayerAppearances)


CREATE TABLE Deliveries (
    delivery_id    INT UNSIGNED      NOT NULL AUTO_INCREMENT,
    match_id       INT UNSIGNED      NOT NULL,
    team_id        INT UNSIGNED      NOT NULL,
    batter_id      INT UNSIGNED      NOT NULL,
    bowler_id      INT UNSIGNED      NOT NULL,
    over_number    TINYINT UNSIGNED  NOT NULL,
    ball_number    TINYINT UNSIGNED  NOT NULL,
    runs_off_bat   TINYINT UNSIGNED  NOT NULL DEFAULT 0,
    extras_type    ENUM('none','wide','no_ball','bye','leg_bye','penalty')
                                      NOT NULL DEFAULT 'none',
    extras_runs    TINYINT UNSIGNED  NOT NULL DEFAULT 0,
    PRIMARY KEY (delivery_id),
    INDEX idx_deliveries_match_over (match_id, over_number, ball_number),
    CONSTRAINT fk_deliveries_matches FOREIGN KEY (match_id)
        REFERENCES Matches (match_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_deliveries_teams FOREIGN KEY (team_id)
        REFERENCES Teams (team_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_deliveries_batters FOREIGN KEY (batter_id)
        REFERENCES Players (player_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_deliveries_bowlers FOREIGN KEY (bowler_id)
        REFERENCES Players (player_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB;

CREATE TABLE Wickets (
    wicket_id        INT UNSIGNED NOT NULL AUTO_INCREMENT,
    delivery_id      INT UNSIGNED NOT NULL,
    batter_out_id    INT UNSIGNED NOT NULL,
    fielder_id       INT UNSIGNED NULL,
    dismissal_type   ENUM('bowled','caught','lbw','run_out','stumped',
                          'hit_wicket','retired','obstructing_the_field')
                                  NOT NULL,
    PRIMARY KEY (wicket_id),
    INDEX idx_wickets_delivery (delivery_id),
    CONSTRAINT fk_wickets_deliveries FOREIGN KEY (delivery_id)
        REFERENCES Deliveries (delivery_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_wickets_batters FOREIGN KEY (batter_out_id)
        REFERENCES Players (player_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_wickets_fielders FOREIGN KEY (fielder_id)
        REFERENCES Players (player_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB;

CREATE TABLE Penalties (
    penalty_id     INT UNSIGNED NOT NULL AUTO_INCREMENT,
    match_id       INT UNSIGNED NOT NULL,
    player_id      INT UNSIGNED NOT NULL,
    penalty_type   ENUM('warning','fine','run_penalty','suspend','ban')
                                NOT NULL,
    penalty_date   DATE         NOT NULL,
    reason         VARCHAR(150) NULL,
    PRIMARY KEY (penalty_id),
    CONSTRAINT fk_penalties_matches FOREIGN KEY (match_id)
        REFERENCES Matches (match_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_penalties_players FOREIGN KEY (player_id)
        REFERENCES Players (player_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB;

CREATE TABLE PlayerAppearances (
    appearance_id    INT UNSIGNED  NOT NULL AUTO_INCREMENT,
    lineup_id        INT UNSIGNED  NOT NULL,
    runs_scored      INT UNSIGNED  NOT NULL DEFAULT 0,
    balls_faced      INT UNSIGNED  NOT NULL DEFAULT 0,
    fours            INT UNSIGNED  NOT NULL DEFAULT 0,
    sixes            INT UNSIGNED  NOT NULL DEFAULT 0,
    overs_bowled     DECIMAL(4,1)  NOT NULL DEFAULT 0.0,
    runs_conceded    INT UNSIGNED  NOT NULL DEFAULT 0,
    wickets_taken    INT UNSIGNED  NOT NULL DEFAULT 0,
    PRIMARY KEY (appearance_id),
    UNIQUE KEY uq_appearances_lineup (lineup_id),
    CONSTRAINT fk_appearances_lineups FOREIGN KEY (lineup_id)
        REFERENCES Lineups (lineup_id)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB;


--  SECTION 5: RESULTS  (Scorecards, Standings, Awards)


CREATE TABLE Scorecards (
    scorecard_id    INT UNSIGNED NOT NULL AUTO_INCREMENT,
    match_id        INT UNSIGNED NOT NULL,
    team_id         INT UNSIGNED NOT NULL,
    total_runs      INT UNSIGNED NOT NULL,
    wickets_lost    INT UNSIGNED NOT NULL,
    overs_played    DECIMAL(4,1)  NOT NULL,
    extras          INT UNSIGNED  NOT NULL DEFAULT 0,
    PRIMARY KEY (scorecard_id),
    UNIQUE KEY uq_scorecards_match_team (match_id, team_id),
    CONSTRAINT fk_scorecards_matches FOREIGN KEY (match_id)
        REFERENCES Matches (match_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_scorecards_teams FOREIGN KEY (team_id)
        REFERENCES Teams (team_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB;

CREATE TABLE Standings (
    standing_id     INT UNSIGNED  NOT NULL AUTO_INCREMENT,
    season_id       INT UNSIGNED  NOT NULL,
    team_id         INT UNSIGNED  NOT NULL,
    matches_played  INT UNSIGNED  NOT NULL DEFAULT 0,
    wins            INT UNSIGNED  NOT NULL DEFAULT 0,
    losses          INT UNSIGNED  NOT NULL DEFAULT 0,
    ties            INT UNSIGNED  NOT NULL DEFAULT 0,
    points          INT           NOT NULL DEFAULT 0,
    net_run_rate    DECIMAL(6,3)  NULL,
    rank_position   INT UNSIGNED  NULL,
    PRIMARY KEY (standing_id),
    UNIQUE KEY uq_standings_season_team (season_id, team_id),
    CONSTRAINT fk_standings_seasons FOREIGN KEY (season_id)
        REFERENCES Seasons (season_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_standings_teams FOREIGN KEY (team_id)
        REFERENCES Teams (team_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT chk_standings_totals
        CHECK (matches_played >= wins + losses + ties)
) ENGINE = InnoDB;

CREATE TABLE Awards (
    award_id     INT UNSIGNED NOT NULL AUTO_INCREMENT,
    season_id    INT UNSIGNED NOT NULL,
    player_id    INT UNSIGNED NULL,
    team_id      INT UNSIGNED NULL,
    award_name   VARCHAR(80)  NOT NULL,
    awarded_on   DATE         NOT NULL,
    PRIMARY KEY (award_id),
    CONSTRAINT fk_awards_seasons FOREIGN KEY (season_id)
        REFERENCES Seasons (season_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_awards_players FOREIGN KEY (player_id)
        REFERENCES Players (player_id)
        ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT fk_awards_teams FOREIGN KEY (team_id)
        REFERENCES Teams (team_id)
        ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT chk_awards_one_winner
        CHECK ( (player_id IS NULL AND team_id IS NOT NULL)
             OR (player_id IS NOT NULL AND team_id IS NULL) )
) ENGINE = InnoDB;