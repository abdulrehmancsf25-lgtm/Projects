INSERT INTO Users (user_id, username, email, password_hash, role, created_at) VALUES
(1,'sys_admin',     'admin@cricketdb.example',   '$2y$10$demoHashNotARealPassword0001','admin',     '2025-11-01 09:00:00'),
(2,'sara_k',        'sara@cricketdb.example',    '$2y$10$demoHashNotARealPassword0002','organiser', '2025-11-02 10:15:00'),
(3,'bilal_h',       'bilal@cricketdb.example',   '$2y$10$demoHashNotARealPassword0003','organiser', '2025-11-02 11:30:00'),
(4,'aleem_dar',     'aleem@cricketdb.example',   '$2y$10$demoHashNotARealPassword0004','official',  '2025-11-03 08:45:00'),
(5,'maria_e',       'maria@cricketdb.example',   '$2y$10$demoHashNotARealPassword0005','official',  '2025-11-03 09:00:00'),
(6,'richard_k',     'richard@cricketdb.example', '$2y$10$demoHashNotARealPassword0006','official',  '2025-11-04 14:20:00'),
(7,'kashif_r',      'kashif@cricketdb.example',  '$2y$10$demoHashNotARealPassword0007','official',  '2025-11-04 15:05:00'),
(8,'public_v',      'viewer@cricketdb.example',  '$2y$10$demoHashNotARealPassword0008','viewer',    '2025-12-01 16:40:00');

INSERT INTO Tournaments (tournament_id, created_by, tournament_name, format, start_date, end_date) VALUES
(1, 2, 'National T20 Cup',     'T20', '2026-03-01', '2026-03-28'),
(2, 3, 'City Premier League',  'ODI', '2026-06-05', '2026-07-20');

INSERT INTO Seasons (season_id, tournament_id, season_label, start_date, end_date, status) VALUES
(1, 1, '2026', '2026-03-01', '2026-03-28', 'ongoing'),
(2, 2, '2026', '2026-06-05', '2026-07-20', 'upcoming');

INSERT INTO Teams (team_id, team_name, category, is_active, city, founded_year) VALUES
(1, 'Blue Star CC',      'Senior',   TRUE,  'Lahore',     1998),
(2, 'Riverside Rangers', 'Senior',   TRUE,  'Karachi',    2005),
(3, 'City Strikers',     'Under-19', TRUE,  'Lahore',     2010),
(4, 'Harbor Hawks',      'Senior',   TRUE,  'Karachi',    1975),
(5, 'Desert Vipers',     'Under-16', TRUE,  'Multan',     2015),
(6, 'Highland Lions',    'Senior',   FALSE, 'Islamabad',  1969);

INSERT INTO TeamRegistrations (registration_id, season_id, team_id, registered_on, status, group_name) VALUES
(1, 1, 1, '2026-02-10', 'approved', 'Group A'),
(2, 1, 2, '2026-02-11', 'approved', 'Group A'),
(3, 1, 3, '2026-02-12', 'approved', 'Group B'),
(4, 1, 4, '2026-02-12', 'approved', 'Group B'),
(5, 2, 4, '2026-05-01', 'pending',  NULL),
(6, 2, 6, '2026-05-02', 'pending',  NULL);

INSERT INTO Coaches (coach_id, team_id, full_name, coach_role, experience_years, hired_on) VALUES
(1, 1, 'Imran Baig',      'head coach',    15, '2020-01-15'),
(2, 1, 'Nadeem Iqbal',    'bowling coach',  9, '2022-04-01'),
(3, 2, 'Tariq Mehmood',   'head coach',    12, '2019-08-01'),
(4, 3, 'Sajjad Hussain',  'head coach',    10, '2021-06-20');

INSERT INTO Players (player_id, full_name, date_of_birth, nationality, playing_role, batting_style, bowling_style) VALUES
(1,  'Ahmed Raza',     '2001-03-14', 'Pakistani', 'batter',       'Right-hand bat',  NULL),
(2,  'Faizan Ali',     '1998-07-22', 'Pakistani', 'all-rounder',  'Right-hand bat',  'Right-arm medium'),
(3,  'Usman Ghani',    '1999-01-05', 'Pakistani', 'bowler',       'Right-hand bat',  'Right-arm fast'),
(4,  'Hamza Sheikh',   '2002-11-30', 'Pakistani', 'wicket-keeper','Right-hand bat',  NULL),
(5,  'Zain Abbas',     '2000-05-17', 'Pakistani', 'batter',       'Left-hand bat',   NULL),
(6,  'Bilal Aslam',    '1997-09-09', 'Pakistani', 'bowler',       'Right-hand bat',  'Right-arm off-spin'),
(7,  'Omar Farooq',    '2000-02-11', 'Pakistani', 'batter',       'Right-hand bat',  NULL),
(8,  'Danish Iqbal',   '1999-06-19', 'Pakistani', 'wicket-keeper','Right-hand bat',  NULL),
(9,  'Taimur Khan',    '2001-08-03', 'Pakistani', 'batter',       'Right-hand bat',  NULL),
(10, 'Shahzad Aziz',   '1997-12-25', 'Pakistani', 'all-rounder',  'Right-hand bat',  'Right-arm leg-spin'),
(11, 'Kamran Sadiq',   '2002-04-08', 'Pakistani', 'bowler',       'Right-hand bat',  'Left-arm fast'),
(12, 'Fahad Masood',   '1998-10-16', 'Pakistani', 'bowler',       'Right-hand bat',  'Right-arm medium'),
(13, 'Hassan Javed',   '2006-01-20', 'Pakistani', 'batter',       'Right-hand bat',  NULL),
(14, 'Ali Raza',       '2007-05-12', 'Pakistani', 'all-rounder',  'Right-hand bat',  'Right-arm medium'),
(15, 'Noor Hassan',    '2006-09-27', 'Pakistani', 'bowler',       'Right-hand bat',  'Right-arm fast'),
(16, 'Saad Bin Zafar', '2007-02-14', 'Pakistani', 'wicket-keeper','Right-hand bat',  NULL),
(17, 'Umar Amin',      '2006-07-07', 'Pakistani', 'batter',       'Left-hand bat',   NULL),
(18, 'Irfan Liaqat',   '2007-11-02', 'Pakistani', 'bowler',       'Right-hand bat',  'Right-arm off-spin'),
(19, 'Yasir Nawaz',    '1996-03-09', 'Pakistani', 'batter',       'Right-hand bat',  NULL),
(20, 'Sohail Malik',   '1998-08-21', 'Pakistani', 'all-rounder',  'Right-hand bat',  'Right-arm medium'),
(21, 'Tanveer Bhatti', '1997-01-17', 'Pakistani', 'bowler',       'Right-hand bat',  'Right-arm fast-medium'),
(22, 'Rizwan Qureshi', '2000-06-30', 'Pakistani', 'wicket-keeper','Right-hand bat',  NULL),
(23, 'Adeel Sharif',   '1999-04-04', 'Pakistani', 'batter',       'Left-hand bat',   NULL),
(24, 'Naveed Chaudhry','1996-12-12', 'Pakistani', 'bowler',       'Right-hand bat',  'Left-arm orthodox');

INSERT INTO PlayerContracts (contract_id, player_id, team_id, jersey_number, start_date, end_date, salary) VALUES
(1,  1,  1, 7,  '2025-10-01', NULL, 45000.00),
(2,  2,  1, 19, '2025-10-01', NULL, 52000.00),
(3,  3,  1, 11, '2025-10-01', NULL, 48000.00),
(4,  4,  1, 5,  '2025-10-01', NULL, 39000.00),
(5,  5,  1, 23, '2025-10-01', NULL, 41000.00),
(6,  6,  1, 3,  '2025-10-01', NULL, 46000.00),
(7,  7,  2, 9,  '2025-10-03', NULL, 44000.00),
(8,  8,  2, 4,  '2025-10-03', NULL, 38000.00),
(9,  9,  2, 14, '2025-10-03', NULL, 42000.00),
(10, 10, 2, 27, '2025-10-03', NULL, 55000.00),
(11, 11, 2, 6,  '2025-10-03', NULL, 47000.00),
(12, 12, 2, 12, '2025-10-03', NULL, 49000.00),
(13, 13, 3, 8,  '2025-10-05', NULL, 18000.00),
(14, 14, 3, 21, '2025-10-05', NULL, 20000.00),
(15, 15, 3, 10, '2025-10-05', NULL, 19000.00),
(16, 16, 3, 2,  '2025-10-05', NULL, 16000.00),
(17, 17, 3, 17, '2025-10-05', NULL, 17000.00),
(18, 18, 3, 25, '2025-10-05', NULL, 18500.00),
(19, 19, 4, 15, '2025-10-07', NULL, 50000.00),
(20, 20, 4, 32, '2025-10-07', NULL, 53000.00),
(21, 21, 4, 1,  '2025-10-07', NULL, 51000.00),
(22, 22, 4, 18, '2025-10-07', NULL, 43000.00),
(23, 23, 4, 29, '2025-10-07', NULL, 45000.00),
(24, 24, 4, 13, '2025-10-07', NULL, 47000.00);

INSERT INTO Venues (venue_id, venue_name, city, country, capacity, pitch_type) VALUES
(1, 'City Cricket Ground', 'Lahore',  'Pakistan', 15000, 'dry'),
(2, 'Riverside Arena',     'Karachi', 'Pakistan', 22000, 'balanced'),
(3, 'Central Stadium',     'Multan',  'Pakistan', 18000, 'green');

INSERT INTO Matches (match_id, season_id, venue_id, home_team_id, away_team_id,
                     match_date, stage, status, result_summary,
                     toss_winner_team_id, toss_decision, winner_team_id) VALUES
(101, 1, 1, 1, 2, '2026-03-05 18:30:00', 'League', 'completed',
     'Blue Star CC won by 24 runs',  1, 'field', 1),
(102, 1, 2, 3, 4, '2026-03-07 18:30:00', 'League', 'completed',
     'Harbor Hawks won by 5 wickets', 4, 'bat',   4),
(103, 1, 1, 1, 3, '2026-03-12 18:30:00', 'League', 'scheduled',
     NULL, NULL, NULL, NULL);

INSERT INTO MatchOfficials (match_official_id, match_id, user_id, official_role) VALUES
(1, 101, 4, 'umpire'),
(2, 101, 5, 'leg_umpire'),
(3, 101, 6, 'third_umpire'),
(4, 101, 7, 'match_referee'),
(5, 102, 5, 'umpire'),
(6, 102, 4, 'leg_umpire'),
(7, 102, 6, 'match_referee'),
(8, 103, 6, 'umpire'),
(9, 103, 7, 'leg_umpire');

INSERT INTO Lineups (lineup_id, match_id, team_id, player_id, is_playing_xi, batting_order) VALUES
(1,  101, 1, 1,  TRUE, 1),
(2,  101, 1, 2,  TRUE, 2),
(3,  101, 1, 3,  TRUE, 3),
(4,  101, 1, 4,  TRUE, 4),
(5,  101, 1, 5,  TRUE, 5),
(6,  101, 1, 6,  TRUE, 6),
(7,  101, 2, 7,  TRUE, 1),
(8,  101, 2, 8,  TRUE, 2),
(9,  101, 2, 9,  TRUE, 3),
(10, 101, 2, 10, TRUE, 4),
(11, 101, 2, 11, TRUE, 5),
(12, 101, 2, 12, TRUE, 6),
(13, 102, 3, 13, TRUE, 1),
(14, 102, 3, 14, TRUE, 2),
(15, 102, 3, 15, TRUE, 3),
(16, 102, 3, 16, TRUE, 4),
(17, 102, 3, 17, TRUE, 5),
(18, 102, 3, 18, TRUE, 6),
(19, 102, 4, 19, TRUE, 1),
(20, 102, 4, 20, TRUE, 2),
(21, 102, 4, 21, TRUE, 3),
(22, 102, 4, 22, TRUE, 4),
(23, 102, 4, 23, TRUE, 5),
(24, 102, 4, 24, TRUE, 6);

INSERT INTO Deliveries (delivery_id, match_id, team_id, batter_id, bowler_id,
                        over_number, ball_number, runs_off_bat, extras_type, extras_runs) VALUES
(1,  101, 1, 1, 12, 1, 1, 1, 'none', 0),
(2,  101, 1, 1, 12, 1, 2, 4, 'none', 0),
(3,  101, 1, 2, 12, 1, 3, 0, 'none', 0),
(4,  101, 1, 5, 12, 1, 4, 1, 'none', 0),
(5,  101, 1, 5, 12, 1, 5, 6, 'none', 0),
(6,  101, 1, 1, 11, 2, 1, 0, 'wide', 1),
(7,  101, 1, 1, 11, 2, 2, 2, 'none', 0),
(8,  101, 1, 5, 11, 2, 3, 4, 'none', 0),
(9,  101, 2, 7, 3,  1, 1, 4, 'none', 0),
(10, 101, 2, 7, 3,  1, 2, 0, 'none', 0),
(11, 101, 2, 9, 3,  1, 3, 1, 'none', 0),
(12, 101, 2, 10, 3, 1, 4, 6, 'none', 0),
(13, 101, 2, 9, 6,  2, 1, 0, 'none', 0),
(14, 101, 2, 10, 6, 2, 2, 4, 'none', 0),
(15, 101, 2, 11, 6, 2, 3, 1, 'none', 0),
(16, 101, 2, 10, 6, 2, 4, 2, 'none', 0);

INSERT INTO Wickets (wicket_id, delivery_id, batter_out_id, fielder_id, dismissal_type) VALUES
(1, 3,  2, NULL, 'bowled'),
(2, 10, 7, 5,    'caught'),
(3, 13, 9, NULL, 'lbw');

INSERT INTO PlayerAppearances (appearance_id, lineup_id, runs_scored, balls_faced,
                               fours, sixes, overs_bowled, runs_conceded, wickets_taken) VALUES
(1,  1,  7,  3, 1, 0, 0.0,  0,  0),
(2,  2,  0,  1, 0, 0, 0.0,  0,  0),
(3,  3,  0,  0, 0, 0, 1.0, 11, 1),
(4,  4,  0,  0, 0, 0, 0.0,  0,  0),
(5,  5, 11,  3, 1, 1, 0.0,  0,  0),
(6,  6,  0,  0, 0, 0, 1.0,  7,  1),
(7,  7,  4,  2, 1, 0, 0.0,  0,  0),
(8,  8,  0,  0, 0, 0, 0.0,  0,  0),
(9,  9,  1,  2, 0, 0, 0.0,  0,  0),
(10, 10, 12, 3, 1, 1, 0.0,  0,  0),
(11, 11, 1,  1, 0, 0, 1.0,  7,  0),
(12, 12, 0,  0, 0, 0, 1.0, 12, 1),
(13, 13, 0, 0, 0, 0, 0.0, 0, 0),
(14, 14, 0, 0, 0, 0, 0.0, 0, 0),
(15, 15, 0, 0, 0, 0, 0.0, 0, 0),
(16, 16, 0, 0, 0, 0, 0.0, 0, 0),
(17, 17, 0, 0, 0, 0, 0.0, 0, 0),
(18, 18, 0, 0, 0, 0, 0.0, 0, 0),
(19, 19, 0, 0, 0, 0, 0.0, 0, 0),
(20, 20, 0, 0, 0, 0, 0.0, 0, 0),
(21, 21, 0, 0, 0, 0, 0.0, 0, 0),
(22, 22, 0, 0, 0, 0, 0.0, 0, 0),
(23, 23, 0, 0, 0, 0, 0.0, 0, 0),
(24, 24, 0, 0, 0, 0, 0.0, 0, 0);

INSERT INTO Scorecards (scorecard_id, match_id, team_id, total_runs, wickets_lost, overs_played, extras) VALUES
(1, 101, 1, 165, 6, 20.0, 12),
(2, 101, 2, 141, 8, 20.0, 8),
(3, 102, 3, 152, 9, 20.0, 10),
(4, 102, 4, 153, 5, 19.2, 6);

INSERT INTO Standings (standing_id, season_id, team_id, matches_played, wins, losses, ties,
                       points, net_run_rate, rank_position) VALUES
(1, 1, 1, 1, 1, 0, 0, 2,  1.200, 1),
(2, 1, 4, 1, 1, 0, 0, 2,  0.350, 2),
(3, 1, 2, 1, 0, 1, 0, 0, -1.200, 3),
(4, 1, 3, 1, 0, 1, 0, 0, -0.350, 4);

INSERT INTO Penalties (penalty_id, match_id, player_id, penalty_type, penalty_date, reason) VALUES
(1, 101, 11, 'warning', '2026-03-05', 'Excessive appealing after the over'),
(2, 101, 3,  'fine',    '2026-03-05', 'On-field argument with the umpire');

INSERT INTO Awards (award_id, season_id, player_id, team_id, award_name, awarded_on) VALUES
(1, 1, 10,   NULL, 'Player of the Tournament', '2026-03-28'),
(2, 1, NULL, 1,    'Fair Play Award',          '2026-03-28');