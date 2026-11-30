CREATE DATABASE Music_Streaming_Platform;
USE  Music_Streaming_Platform;

SELECT DATABASE(); 
show tables;

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    country VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO users
(username, email, password, country)
VALUES
('Sai', 'sai@gmail.com', 'demo123', 'India'),
('Gopal', 'gopal@gmail.com', 'demo123', 'India'),
('Rahul', 'rahul@gmail.com', 'demo123', 'India'),
('Kiran', 'kiran@gmail.com', 'demo123', 'India'),
('Arjun', 'arjun@gmail.com', 'demo123', 'India'); 
CREATE TABLE artists (
    artist_id INT AUTO_INCREMENT PRIMARY KEY,
    artist_name VARCHAR(150) NOT NULL,
    country VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
); 

INSERT INTO artists (artist_name, country)
VALUES
('Anirudh', 'India'),
('A R Rahman', 'India'),
('Devi Sri Prasad', 'India'),
('Thaman', 'India'),
('Ilaiyaraaja', 'India'); 
CREATE TABLE albums (
    album_id INT AUTO_INCREMENT PRIMARY KEY,
    artist_id INT NOT NULL,
    album_name VARCHAR(150) NOT NULL,
    release_date DATE,
    FOREIGN KEY (artist_id)
        REFERENCES artists(artist_id)
);  

INSERT INTO albums
(artist_id, album_name, release_date)
VALUES
(1, 'Vikram', '2022-06-03'),
(1, 'Master', '2021-01-13'),
(1, 'Jailer', '2023-08-10'),
(1, 'Leo', '2023-10-19'),
(2, 'Roja', '1992-08-15'),
(2, 'Bombay', '1995-04-07'),
(2, 'Dil Se', '1998-08-21'),
(2, 'Guru', '2007-01-12'),
(3, 'Pushpa', '2021-12-17'),
(3, 'Rangasthalam', '2018-03-30'); 
CREATE TABLE tracks (
    track_id INT AUTO_INCREMENT PRIMARY KEY,
    album_id INT NOT NULL,
    genre_id INT NOT NULL,
    title VARCHAR(200) NOT NULL,
    duration_seconds INT NOT NULL,
    play_count BIGINT DEFAULT 0,
    FOREIGN KEY (album_id)
        REFERENCES albums(album_id),
    FOREIGN KEY (genre_id)
        REFERENCES genres(genre_id)
);
INSERT INTO tracks
(album_id, genre_id, title, duration_seconds, play_count)

SELECT
    a.album_id,
    g.genre_id,
    x.title,
    x.duration_seconds,
    0
FROM (
    SELECT 1 AS rn, 'Vikram Title Track' AS title, 245 AS duration_seconds
    UNION ALL SELECT 2, 'Vaathi Coming', 240
    UNION ALL SELECT 3, 'Master the Blaster', 225
    UNION ALL SELECT 4, 'Hukum', 210
    UNION ALL SELECT 5, 'Naa Ready', 250
    UNION ALL SELECT 6, 'Roja Jaaneman', 260
    UNION ALL SELECT 7, 'Chinna Chinna Aasai', 270
    UNION ALL SELECT 8, 'Dil Se Re', 280
    UNION ALL SELECT 9, 'Jiya Jale', 265
    UNION ALL SELECT 10, 'Tere Bina', 290
    UNION ALL SELECT 11, 'Srivalli', 235
    UNION ALL SELECT 12, 'Oo Antava', 210
    UNION ALL SELECT 13, 'Rangamma Mangamma', 245
    UNION ALL SELECT 14, 'Butta Bomma', 220
    UNION ALL SELECT 15, 'Samajavaragamana', 250
    UNION ALL SELECT 16, 'Ninnila', 245
    UNION ALL SELECT 17, 'Kalaavathi', 235
    UNION ALL SELECT 18, 'Penny', 225
    UNION ALL SELECT 19, 'Dookudu Title Song', 230
    UNION ALL SELECT 20, 'Mounamelanoyi', 275
) AS x
JOIN (
    SELECT album_id,
           ROW_NUMBER() OVER (ORDER BY album_id) AS rn
    FROM albums
) AS a ON a.rn = x.rn
JOIN genres g
    ON g.genre_name = 'Pop'
WHERE x.rn <= (SELECT COUNT(*) FROM albums);
CREATE TABLE genres (
    genre_id INT AUTO_INCREMENT PRIMARY KEY,
    genre_name VARCHAR(100) NOT NULL UNIQUE,
    description VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO genres (genre_name, description)
VALUES
('Pop', 'Popular contemporary music'),
('Rock', 'Rock and electric guitar music'),
('Classical', 'Traditional orchestral music'),
('Melody', 'Melodic and soft music'),
('Hip Hop', 'Rap and hip hop music'),
('Jazz', 'Jazz instrumental and vocal music'),
('Romantic', 'Romantic love songs'),
('Devotional', 'Spiritual and religious music'),
('Folk', 'Traditional folk music'),
('Electronic', 'Electronic dance music'),
('Dance', 'Dance and party music'),
('Country', 'Country style music'),
('R&B', 'Rhythm and blues music'),
('Blues', 'Blues music'),
('Reggae', 'Reggae music'),
('Instrumental', 'Music without vocals'),
('Western', 'Western style music'),
('Indie', 'Independent music'),
('Traditional', 'Traditional regional music'),
('Lo-fi', 'Relaxing low-fidelity music');


CREATE TABLE playlists (
    playlist_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    playlist_name VARCHAR(150) NOT NULL,
    description VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
); 
INSERT INTO playlists (user_id, playlist_name, description)
SELECT
    u.user_id,
    CASE MOD(n.n - 1, 20)
        WHEN 0 THEN 'My Favourite Songs'
        WHEN 1 THEN 'Morning Motivation'
        WHEN 2 THEN 'Romantic Hits'
        WHEN 3 THEN 'Workout Music'
        WHEN 4 THEN 'Relaxing Melodies'
        WHEN 5 THEN 'Telugu Hits'
        WHEN 6 THEN 'Tamil Super Hits'
        WHEN 7 THEN 'Hindi Classics'
        WHEN 8 THEN 'Travel Songs'
        WHEN 9 THEN 'Party Beats'
        WHEN 10 THEN 'Sad Songs Collection'
        WHEN 11 THEN 'Rock Collection'
        WHEN 12 THEN 'Devotional Songs'
        WHEN 13 THEN 'Love Forever'
        WHEN 14 THEN 'Night Vibes'
        WHEN 15 THEN 'Study Music'
        WHEN 16 THEN 'Trending Songs'
        WHEN 17 THEN 'Old Memories'
        WHEN 18 THEN 'Weekend Playlist'
        WHEN 19 THEN 'Dance Hits'
    END,
    'Music playlist collection'
FROM users u
CROSS JOIN (
    SELECT 1 AS n UNION ALL SELECT 2 UNION ALL
    SELECT 3 UNION ALL SELECT 4 UNION ALL
    SELECT 5 UNION ALL SELECT 6 UNION ALL
    SELECT 7 UNION ALL SELECT 8 UNION ALL
    SELECT 9 UNION ALL SELECT 10 UNION ALL
    SELECT 11 UNION ALL SELECT 12 UNION ALL
    SELECT 13 UNION ALL SELECT 14 UNION ALL
    SELECT 15 UNION ALL SELECT 16 UNION ALL
    SELECT 17 UNION ALL SELECT 18 UNION ALL
    SELECT 19 UNION ALL SELECT 20
) AS n
WHERE u.user_id = (
    SELECT MIN(user_id)
    FROM users u2
    WHERE u2.user_id = u.user_id
)
LIMIT 20; 
CREATE TABLE playlist_tracks (
    playlist_track_id INT AUTO_INCREMENT PRIMARY KEY,
    playlist_id INT NOT NULL,
    track_id INT NOT NULL,
    added_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (playlist_id)
        REFERENCES playlists(playlist_id),

    FOREIGN KEY (track_id)
        REFERENCES tracks(track_id),

    UNIQUE (playlist_id, track_id)
); 
INSERT INTO playlist_tracks
(playlist_id, track_id)
SELECT
    p.playlist_id,
    t.track_id
FROM playlists p
CROSS JOIN tracks t
WHERE NOT EXISTS (
    SELECT 1
    FROM playlist_tracks pt
    WHERE pt.playlist_id = p.playlist_id
      AND pt.track_id = t.track_id
)
ORDER BY p.playlist_id, t.track_id
LIMIT 20;  
CREATE TABLE listens (
    listen_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    track_id INT NOT NULL,
    listened_seconds INT NOT NULL,
    listened_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_listens_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id),
	CONSTRAINT fk_listens_track
        FOREIGN KEY (track_id)
        REFERENCES tracks(track_id),
	CHECK (listened_seconds >= 0)
); 
INSERT INTO listens
(user_id, track_id, listened_seconds, listened_at)
SELECT
    x.user_id,
    x.track_id,
    CASE MOD(x.rn, 3)
        WHEN 0 THEN 20
        WHEN 1 THEN 35
        ELSE 180
    END,
    DATE_SUB(NOW(), INTERVAL MOD(x.rn, 30) DAY)
FROM (
    SELECT
        ROW_NUMBER() OVER (
            ORDER BY users.user_id, tracks.track_id
        ) AS rn,
        users.user_id,
        tracks.track_id
    FROM users
    CROSS JOIN tracks
) AS x
WHERE x.rn <= 30; 
SELECT * FROM listens; 
CREATE TABLE likes (
    like_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    track_id INT NOT NULL,
    liked_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_likes_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id),

    CONSTRAINT fk_likes_track
        FOREIGN KEY (track_id)
        REFERENCES tracks(track_id),

    CONSTRAINT unique_user_track
        UNIQUE (user_id, track_id)
);
INSERT INTO likes (user_id, track_id)
SELECT
    x.user_id,
    x.track_id
FROM (
    SELECT
        u.user_id,
        t.track_id,
        ROW_NUMBER() OVER (
            ORDER BY u.user_id, t.track_id
        ) AS rn
    FROM users u
    CROSS JOIN tracks t
) AS x
WHERE x.rn <= 20
AND NOT EXISTS (
    SELECT 1
    FROM likes l
    WHERE l.user_id = x.user_id
      AND l.track_id = x.track_id
);
select* from likes; 
UPDATE users
SET username = CASE user_id
    WHEN 1 THEN 'Sai Kumar'
    WHEN 2 THEN 'Rahul Sharma'
    WHEN 3 THEN 'Arjun Reddy'
    WHEN 4 THEN 'Priya'
    WHEN 5 THEN 'Kiran Kumar'
    WHEN 6 THEN 'Ananya'
    WHEN 7 THEN 'Vamsi Krishna'
    WHEN 8 THEN 'Sneha'
    WHEN 9 THEN 'Rohit'
    WHEN 10 THEN 'Deepika'
    ELSE username
END
WHERE user_id BETWEEN 1 AND 10; 
CREATE TABLE subscriptions (
    subscription_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    plan_name VARCHAR(50) NOT NULL,
    monthly_price DECIMAL(10,2) NOT NULL,
    royalty_rate_per_play DECIMAL(10,5) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'Active',

    CONSTRAINT fk_subscriptions_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id),

    CHECK (plan_name IN
        ('Free', 'Premium', 'Student', 'Family')),

    CHECK (monthly_price >= 0),

    CHECK (royalty_rate_per_play >= 0),

    CHECK (status IN
        ('Active', 'Expired', 'Cancelled'))
);
INSERT INTO subscriptions
(
    user_id,
    plan_name,
    monthly_price,
    royalty_rate_per_play,
    start_date,
    end_date,
    status
)
SELECT
    x.user_id,

    CASE MOD(x.rn - 1, 4)
        WHEN 0 THEN 'Free'
        WHEN 1 THEN 'Premium'
        WHEN 2 THEN 'Student'
        WHEN 3 THEN 'Family'
    END,

    CASE MOD(x.rn - 1, 4)
        WHEN 0 THEN 0.00
        WHEN 1 THEN 199.00
        WHEN 2 THEN 99.00
        WHEN 3 THEN 299.00
    END,

    CASE MOD(x.rn - 1, 4)
        WHEN 0 THEN 0.00500
        WHEN 1 THEN 0.00800
        WHEN 2 THEN 0.00600
        WHEN 3 THEN 0.00700
    END,

    CURDATE(),
    DATE_ADD(CURDATE(), INTERVAL 1 MONTH),
    'Active'
FROM (
    SELECT
        user_id,
        ROW_NUMBER() OVER (ORDER BY user_id) AS rn
    FROM users
) AS x
WHERE NOT EXISTS (
    SELECT 1
    FROM subscriptions s
    WHERE s.user_id = x.user_id
      AND s.status = 'Active'
);
CREATE TABLE podcasts (
    podcast_id INT AUTO_INCREMENT PRIMARY KEY,
    podcast_name VARCHAR(200) NOT NULL,
    host_name VARCHAR(150) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO podcasts
(podcast_name, host_name, description)
VALUES
('Tech Talks', 'Rahul', 'Technology and AI discussions'),
('Music World', 'Arjun', 'Music and entertainment'),
('Career Guide', 'Priya', 'Career and interview preparation'),
('Daily News', 'Kiran', 'Daily news and current affairs'),
('Learning Hub', 'Sneha', 'Education and learning'); 

CREATE TABLE episodes (
    episode_id INT AUTO_INCREMENT PRIMARY KEY,
    podcast_id INT NOT NULL,
    episode_name VARCHAR(200) NOT NULL,
    duration_seconds INT NOT NULL,
    release_date DATE,
    FOREIGN KEY (podcast_id)
        REFERENCES podcasts(podcast_id)
);
INSERT INTO episodes
(podcast_id, episode_name, duration_seconds, release_date)
VALUES
(1, 'Introduction to Artificial Intelligence', 1800, '2026-01-05'),
(1, 'Future of Machine Learning', 2400, '2026-01-10'),
(2, 'History of Indian Music', 1500, '2026-01-12'),
(2, 'Latest Music Trends', 2100, '2026-01-15'),
(3, 'How to Prepare for Interviews', 1800, '2026-01-18'),
(4, 'Technology News Today', 1200, '2026-01-20'),
(5, 'SQL Learning for Beginners', 2000, '2026-01-22');
CREATE TABLE podcast_listens (
    podcast_listen_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    episode_id INT NOT NULL,
    listened_seconds INT NOT NULL,
    completed BOOLEAN DEFAULT FALSE,
    listened_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id)
        REFERENCES users(user_id),

    FOREIGN KEY (episode_id)
        REFERENCES episodes(episode_id)
);
INSERT INTO podcast_listens
(user_id, episode_id, listened_seconds, completed)
VALUES
(1, 1, 1800, TRUE),
(2, 1, 900, FALSE),
(3, 2, 2400, TRUE),
(1, 3, 1200, FALSE),
(2, 4, 2100, TRUE),
(3, 5, 1800, TRUE),
(1, 7, 1000, FALSE);
CREATE TABLE downloads (
    download_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    track_id INT NOT NULL,
    device_id VARCHAR(150) NOT NULL,
    downloaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id)
        REFERENCES users(user_id),

    FOREIGN KEY (track_id)
        REFERENCES tracks(track_id)
);
INSERT INTO downloads
(user_id, track_id, device_id)
SELECT 1, track_id, 'MOBILE001'
FROM tracks
ORDER BY track_id
LIMIT 1;
INSERT INTO downloads
(user_id, track_id, device_id)
SELECT 1, track_id, 'MOBILE001'
FROM tracks
ORDER BY track_id
LIMIT 1 OFFSET 1;
INSERT INTO downloads
(user_id, track_id, device_id)
SELECT 2, track_id, 'LAPTOP001'
FROM tracks
ORDER BY track_id
LIMIT 1 OFFSET 2;
INSERT INTO downloads
(user_id, track_id, device_id)
SELECT 2, track_id, 'MOBILE002'
FROM tracks
ORDER BY track_id
LIMIT 1 OFFSET 3;
INSERT INTO downloads
(user_id, track_id, device_id)
SELECT 3, track_id, 'TABLET001'
FROM tracks
ORDER BY track_id
LIMIT 1 OFFSET 4;
INSERT INTO downloads
(user_id, track_id, device_id)
SELECT 3, track_id, 'MOBILE003'
FROM tracks
ORDER BY track_id
LIMIT 1;
CREATE TABLE royalties (
    royalty_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    artist_id INT NOT NULL,
    period DATE NOT NULL,
    total_plays BIGINT DEFAULT 0,
    royalty_amount DECIMAL(12,2) DEFAULT 0.00,
    payment_status ENUM('Pending','Paid')
        DEFAULT 'Pending',

    UNIQUE KEY unique_artist_period (artist_id, period),

    FOREIGN KEY (artist_id)
        REFERENCES artists(artist_id)
); 
INSERT INTO royalties
(artist_id, period, total_plays, royalty_amount, payment_status)
VALUES
(1, '2026-01-01', 1200, 120.00, 'Paid'),
(2, '2026-01-01', 950, 95.00, 'Pending'),
(3, '2026-01-01', 1500, 150.00, 'Pending'),
(1, '2026-02-01', 1400, 140.00, 'Pending'),
(2, '2026-02-01', 1100, 110.00, 'Paid'),
(3, '2026-02-01', 1800, 180.00, 'Pending'); 
CREATE TABLE family_plans (
    plan_id INT AUTO_INCREMENT PRIMARY KEY,
    owner_user_id INT NOT NULL,
    plan_name VARCHAR(100) NOT NULL,
    max_members INT DEFAULT 6,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (owner_user_id)
        REFERENCES users(user_id)
);
INSERT INTO family_plans
(owner_user_id, plan_name, max_members)
VALUES
(1, 'Sai Family Premium', 6),
(2, 'Rahul Family Premium', 6);
CREATE TABLE family_members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    plan_id INT NOT NULL,
    user_id INT NOT NULL,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    UNIQUE KEY unique_family_user (plan_id, user_id),

    FOREIGN KEY (plan_id)
        REFERENCES family_plans(plan_id),

    FOREIGN KEY (user_id)
        REFERENCES users(user_id)
);
INSERT INTO family_members
(plan_id, user_id)
VALUES
(1, 1),
(1, 2),
(1, 3),
(2, 2),
(2, 1); 
CREATE TABLE ad_events (
    ad_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    tracks_before_ad INT DEFAULT 5,
    event_time DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id)
        REFERENCES users(user_id)
); 
INSERT INTO ad_events
(user_id, tracks_before_ad)
VALUES
(1, 5),
(1, 5),
(2, 5),
(3, 5); 
SELECT * FROM users;
ALTER TABLE users
ADD COLUMN tracks_since_ad INT DEFAULT 0; 

DELIMITER //

CREATE TRIGGER trg_free_user_ads
AFTER INSERT ON listens
FOR EACH ROW
BEGIN

    IF (
        SELECT plan_type
        FROM users
        WHERE user_id = NEW.user_id
    ) = 'Free' THEN

        UPDATE users
        SET tracks_since_ad = tracks_since_ad + 1
        WHERE user_id = NEW.user_id;

        IF (
            SELECT tracks_since_ad
            FROM users
            WHERE user_id = NEW.user_id
        ) >= 5 THEN

            INSERT INTO ad_events
            (user_id, tracks_before_ad)
            VALUES
            (NEW.user_id, 5);

            UPDATE users
            SET tracks_since_ad = 0
            WHERE user_id = NEW.user_id;

        END IF;

    END IF;

END //

DELIMITER ; 

DESC users; 

ALTER TABLE users
ADD COLUMN plan_type ENUM('Free','Premium','Family','Student')
DEFAULT 'Free'; 

UPDATE users
SET plan_type = 'Free'
WHERE user_id = 1;

UPDATE users
SET plan_type = 'Premium'
WHERE user_id = 2;

UPDATE users
SET plan_type = 'Student'
WHERE user_id = 3;

SELECT user_id, username, plan_type
FROM users
WHERE plan_type = 'Free'; 

SELECT * FROM ad_events
WHERE user_id = 1; 
SELECT user_id, username, tracks_since_ad
FROM users
WHERE user_id = 1;

DESC listens; 

ALTER TABLE listens
ADD COLUMN is_valid_play BOOLEAN DEFAULT FALSE; 

DELIMITER //

CREATE TRIGGER trg_validate_play
BEFORE INSERT ON listens
FOR EACH ROW
BEGIN

    IF NEW.listened_seconds >= 30 THEN
        SET NEW.is_valid_play = TRUE;
    ELSE
        SET NEW.is_valid_play = FALSE;
    END IF;

END //

DELIMITER ; 

USE music_streaming_platform;

DROP TRIGGER IF EXISTS trg_update_play_count;

DELIMITER //

CREATE TRIGGER trg_update_play_count
AFTER INSERT ON listens
FOR EACH ROW
BEGIN
    IF NEW.is_valid_play = TRUE THEN

        UPDATE tracks
        SET play_count = COALESCE(play_count, 0) + 1
        WHERE track_id = NEW.track_id;

    END IF;
END //

DELIMITER ;

SELECT track_id INTO @track1
FROM tracks
ORDER BY track_id
LIMIT 1;

SELECT track_id INTO @track2
FROM tracks
ORDER BY track_id
LIMIT 1 OFFSET 1;

SELECT @track1, @track2;

INSERT INTO listens
(user_id, track_id, listened_seconds)
VALUES
(1, @track1, 20),
(1, @track2, 35);

SELECT
    listen_id,
    user_id,
    track_id,
    listened_seconds,
    is_valid_play
FROM listens
ORDER BY listen_id DESC
LIMIT 2; 

DESC royalties; 
drop TRIGGER trg_calculate_royalty
DELIMITER //

CREATE TRIGGER trg_calculate_royalty
AFTER INSERT ON listens
FOR EACH ROW
BEGIN

    IF NEW.listened_seconds >= 30 THEN

        INSERT INTO royalties
        (
            artist_id,
            period,
            total_plays,
            royalty_amount,
            payment_status
        )
        SELECT
            t.artist_id,
            STR_TO_DATE(
                DATE_FORMAT(NEW.listened_at, '%Y-%m-01'),
                '%Y-%m-%d'
            ),
            1,
            t.royalty_rate,
            'Pending'
        FROM tracks t
        WHERE t.track_id = NEW.track_id

        ON DUPLICATE KEY UPDATE
            total_plays = total_plays + 1,
            royalty_amount =
                royalty_amount + VALUES(royalty_amount);

    END IF;

END //

DELIMITER ;

USE music_streaming_platform;

SELECT user_id, username
FROM users;
SELECT track_id, title, album_id, play_count
FROM tracks;

DESCRIBE tracks;
DESCRIBE albums;
DESCRIBE listens;
DESCRIBE royalties;

SHOW TRIGGERS;

USE music_streaming_platform;

SHOW CREATE TRIGGER trg_calculate_royalty;

DESCRIBE tracks;
DESCRIBE albums;
DESCRIBE royalties;

ALTER TABLE tracks
ADD COLUMN royalty_rate DECIMAL(8,4) NOT NULL DEFAULT 0.0100;
SHOW INDEX FROM royalties;
ALTER TABLE royalties
ADD UNIQUE KEY uq_artist_period (artist_id, period);

DROP TRIGGER IF EXISTS trg_calculate_royalty;
DELIMITER //
CREATE TRIGGER trg_calculate_royalty
AFTER INSERT ON listens
FOR EACH ROW
BEGIN
    IF NEW.listened_seconds >= 30 THEN
        INSERT INTO royalties
        (
            artist_id,
            period,
            total_plays,
            royalty_amount,
            payment_status
        )
        SELECT
            a.artist_id,
            DATE_FORMAT(CURDATE(), '%Y-%m-01'),
            1,
            t.royalty_rate,
            'Pending'
        FROM tracks t
        JOIN albums a
            ON t.album_id = a.album_id
        WHERE t.track_id = NEW.track_id
        ON DUPLICATE KEY UPDATE
            total_plays = total_plays + 1,
            royalty_amount = royalty_amount +
                (
                    SELECT royalty_rate
                    FROM tracks
                    WHERE track_id = NEW.track_id
                );
    END IF;
END //
DELIMITER ;

INSERT INTO listens
(user_id, track_id, listened_seconds)
VALUES
(1, 31, 45),
(1, 32, 20),
(1, 33, 60),
(2, 34, 35),
(2, 35, 15),
(3, 31, 50),
(3, 32, 40),
(4, 33, 25),
(4, 34, 55),
(5, 35, 60);

SELECT *
FROM listens
ORDER BY listen_id DESC
LIMIT 10;

SELECT
    ar.artist_name,
    r.period,
    r.total_plays,
    r.royalty_amount,
    r.payment_status
FROM royalties r
JOIN artists ar
    ON r.artist_id = ar.artist_id;
    
    SHOW TRIGGERS;
    
    SELECT
    track_id,
    title,
    play_count
FROM tracks
ORDER BY track_id;

SELECT
    ar.artist_name,
    SUM(r.total_plays) AS total_valid_plays,
    SUM(r.royalty_amount) AS total_royalty
FROM royalties r
JOIN artists ar
    ON r.artist_id = ar.artist_id
GROUP BY ar.artist_id, ar.artist_name
ORDER BY total_royalty DESC;

SELECT * FROM family_plans;
SELECT * FROM family_members;

DELIMITER //

CREATE TRIGGER trg_family_member_limit
BEFORE INSERT ON family_members
FOR EACH ROW
BEGIN

    DECLARE member_count INT;
    DECLARE member_limit INT;

    SELECT max_members
    INTO member_limit
    FROM family_plans
    WHERE plan_id = NEW.plan_id;

    SELECT COUNT(*)
    INTO member_count
    FROM family_members
    WHERE plan_id = NEW.plan_id;

    IF member_count >= member_limit THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Family plan limit exceeded! Maximum 6 members allowed.';

    END IF;

END //

DELIMITER ; 

SELECT
    plan_id,
    COUNT(*) AS total_members
FROM family_members
GROUP BY plan_id;


SELECT user_id, username
FROM users; 
SELECT *
FROM family_members
WHERE plan_id = 1; 

SELECT user_id, username
FROM users
ORDER BY user_id; 

SELECT plan_id, user_id
FROM family_members
WHERE plan_id = 1; 

SELECT
    u.user_id,
    u.username
FROM users u
WHERE u.user_id NOT IN (
    SELECT fm.user_id
    FROM family_members fm
    WHERE fm.plan_id = 1
); 

SELECT plan_id, user_id
FROM family_members
ORDER BY plan_id, user_id; 

SELECT u.user_id, u.username
FROM users u
WHERE NOT EXISTS (
    SELECT 1
    FROM family_members fm
    WHERE fm.plan_id = 1
      AND fm.user_id = u.user_id
);



INSERT INTO family_members (plan_id, user_id)
VALUES
(1, 4),
(1, 5); 

SELECT *
FROM family_members
WHERE plan_id = 1; 

SELECT
    plan_id,
    COUNT(*) AS total_members
FROM family_members
WHERE plan_id = 1
GROUP BY plan_id; 

SHOW TRIGGERS; 


DESCRIBE tracks;
DESCRIBE likes;
DESCRIBE playlist_tracks;
DESCRIBE playlists;
DESCRIBE downloads;
DESCRIBE family_members;
SHOW TRIGGERS;

DROP TRIGGER IF EXISTS trg_update_play_count;

DELIMITER //

CREATE TRIGGER trg_update_play_count
AFTER INSERT ON listens
FOR EACH ROW
BEGIN
    IF NEW.is_valid_play = TRUE THEN
        UPDATE tracks
        SET play_count = COALESCE(play_count, 0) + 1
        WHERE track_id = NEW.track_id;
    END IF;
END //

DELIMITER ; 

SELECT track_id, title, play_count
FROM tracks; 

ALTER TABLE tracks
ADD COLUMN like_count INT DEFAULT 0; 

DROP TRIGGER IF EXISTS trg_update_like_count;

DELIMITER //

CREATE TRIGGER trg_update_like_count
AFTER INSERT ON likes
FOR EACH ROW
BEGIN
    UPDATE tracks
    SET like_count = COALESCE(like_count, 0) + 1
    WHERE track_id = NEW.track_id;
END //

DELIMITER ;

SELECT * FROM likes;

SELECT track_id, title, like_count
FROM tracks; 

DROP TRIGGER IF EXISTS trg_prevent_duplicate_tracks;

DELIMITER //

CREATE TRIGGER trg_prevent_duplicate_tracks
BEFORE INSERT ON playlist_tracks
FOR EACH ROW
BEGIN
    IF EXISTS (
        SELECT 1
        FROM playlist_tracks
        WHERE playlist_id = NEW.playlist_id
          AND track_id = NEW.track_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'This track already exists in the playlist!';
    END IF;
END //

DELIMITER ; 

SELECT * FROM playlist_tracks; 

DROP TRIGGER IF EXISTS trg_calculate_royalty;

DELIMITER //

CREATE TRIGGER trg_calculate_royalty
AFTER INSERT ON listens
FOR EACH ROW
BEGIN
    IF NEW.is_valid_play = TRUE THEN

        INSERT INTO royalties
        (
            artist_id,
            period,
            total_plays,
            royalty_amount,
            payment_status
        )
        SELECT
            a.artist_id,
            DATE_FORMAT(CURDATE(), '%Y-%m-01'),
            1,
            t.royalty_rate,
            'Pending'
        FROM tracks t
        JOIN albums a
            ON t.album_id = a.album_id
        WHERE t.track_id = NEW.track_id

        ON DUPLICATE KEY UPDATE
            total_plays = total_plays + 1,
            royalty_amount = royalty_amount + (
                SELECT royalty_rate
                FROM tracks
                WHERE track_id = NEW.track_id
            );

    END IF;
END //

DELIMITER ; 

SELECT
    ar.artist_name,
    r.period,
    r.total_plays,
    r.royalty_amount,
    r.payment_status
FROM royalties r
JOIN artists ar
    ON r.artist_id = ar.artist_id; 
    
DROP TRIGGER IF EXISTS trg_family_member_limit;

DELIMITER //

CREATE TRIGGER trg_family_member_limit
BEFORE INSERT ON family_members
FOR EACH ROW
BEGIN
    DECLARE member_count INT;
    DECLARE member_limit INT;

    SELECT max_members
    INTO member_limit
    FROM family_plans
    WHERE plan_id = NEW.plan_id;

    SELECT COUNT(*)
    INTO member_count
    FROM family_members
    WHERE plan_id = NEW.plan_id;

    IF member_count >= member_limit THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Family plan limit exceeded! Maximum 6 members allowed.';
    END IF;
END //

DELIMITER ; 

SELECT
    plan_id,
    COUNT(*) AS total_members
FROM family_members
GROUP BY plan_id; 

CREATE TABLE IF NOT EXISTS download_logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    download_id INT,
    user_id INT,
    track_id INT,
    device_id VARCHAR(100),
    logged_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
); 

DROP TRIGGER IF EXISTS trg_log_download_device;

DELIMITER //

CREATE TRIGGER trg_log_download_device
AFTER INSERT ON downloads
FOR EACH ROW
BEGIN
    INSERT INTO download_logs
    (
        download_id,
        user_id,
        track_id,
        device_id
    )
    VALUES
    (
        NEW.download_id,
        NEW.user_id,
        NEW.track_id,
        NEW.device_id
    );
END //

DELIMITER ; 

SELECT * FROM download_logs; 

DROP TRIGGER IF EXISTS trg_playlist_size_limit;

DELIMITER //

CREATE TRIGGER trg_playlist_size_limit
BEFORE INSERT ON playlist_tracks
FOR EACH ROW
BEGIN
    DECLARE track_count INT;

    SELECT COUNT(*)
    INTO track_count
    FROM playlist_tracks
    WHERE playlist_id = NEW.playlist_id;

    IF track_count >= 100 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Playlist limit exceeded! Maximum 100 tracks allowed.';
    END IF;
END //

DELIMITER ; 

SELECT
    playlist_id,
    COUNT(*) AS total_tracks
FROM playlist_tracks
GROUP BY playlist_id; 

SHOW TRIGGERS; 

SELECT track_id, title, play_count
FROM tracks; 
SELECT track_id, title, like_count
FROM tracks;
SELECT * FROM royalties;


--   veiws
CREATE OR REPLACE VIEW v_top_tracks_weekly AS
SELECT
    t.track_id,
    t.title,
    COUNT(l.listen_id) AS weekly_plays
FROM tracks t
JOIN listens l
    ON t.track_id = l.track_id
WHERE l.is_valid_play = TRUE
  AND YEARWEEK(l.listened_at, 1) = YEARWEEK(CURDATE(), 1)
GROUP BY t.track_id, t.title;

SELECT *
FROM v_top_tracks_weekly
ORDER BY weekly_plays DESC
LIMIT 20; 

CREATE OR REPLACE VIEW v_user_listening_summary AS
SELECT
    u.user_id,
    u.username,
    COUNT(l.listen_id) AS total_listens,
    SUM(CASE
        WHEN l.is_valid_play = TRUE THEN 1
        ELSE 0
    END) AS valid_plays,
    ROUND(COALESCE(SUM(l.listened_seconds), 0) / 60, 2)
        AS total_listening_minutes
FROM users u
LEFT JOIN listens l
    ON u.user_id = l.user_id
GROUP BY u.user_id, u.username; 

SELECT *
FROM v_user_listening_summary; 

CREATE OR REPLACE VIEW v_artist_stats AS
SELECT
    ar.artist_id,
    ar.artist_name,
    COUNT(DISTINCT al.album_id) AS total_albums,
    COUNT(DISTINCT t.track_id) AS total_tracks,
    COALESCE(SUM(t.play_count), 0) AS total_plays,
    COALESCE(SUM(t.like_count), 0) AS total_likes
FROM artists ar
LEFT JOIN albums al
    ON ar.artist_id = al.artist_id
LEFT JOIN tracks t
    ON al.album_id = t.album_id
GROUP BY ar.artist_id, ar.artist_name; 

SELECT *
FROM v_artist_stats
ORDER BY total_plays DESC; 

CREATE OR REPLACE VIEW v_playlist_details AS
SELECT
    p.playlist_id,
    p.playlist_name,
    u.username,
    COUNT(t.track_id) AS total_tracks,
    COALESCE(SUM(t.duration_seconds), 0) AS total_duration_seconds
FROM playlists p
JOIN users u
    ON p.user_id = u.user_id
LEFT JOIN playlist_tracks pt
    ON p.playlist_id = pt.playlist_id
LEFT JOIN tracks t
    ON pt.track_id = t.track_id
GROUP BY
    p.playlist_id,
    p.playlist_name,
    u.username; 
    
    SELECT *
FROM v_playlist_details; 

CREATE OR REPLACE VIEW v_artist_royalties AS
SELECT
    ar.artist_id,
    ar.artist_name,
    SUM(r.total_plays) AS total_valid_plays,
    SUM(r.royalty_amount) AS total_royalty,
    SUM(CASE
        WHEN r.payment_status = 'Paid'
        THEN r.royalty_amount
        ELSE 0
    END) AS paid_amount,
    SUM(CASE
        WHEN r.payment_status = 'Pending'
        THEN r.royalty_amount
        ELSE 0
    END) AS pending_amount
FROM artists ar
LEFT JOIN royalties r
    ON ar.artist_id = r.artist_id
GROUP BY ar.artist_id, ar.artist_name; 

SELECT *
FROM v_artist_royalties
ORDER BY total_royalty DESC; 

CREATE OR REPLACE VIEW v_podcast_stats AS
SELECT
    p.podcast_id,
    p.podcast_name,
    COUNT(DISTINCT e.episode_id) AS total_episodes,
    COUNT(pl.podcast_listen_id) AS total_plays
FROM podcasts p
LEFT JOIN episodes e
    ON p.podcast_id = e.podcast_id
LEFT JOIN podcast_listens pl
    ON e.episode_id = pl.episode_id
GROUP BY p.podcast_id, p.podcast_name; 

SELECT *
FROM v_podcast_stats
ORDER BY total_plays DESC; 

CREATE OR REPLACE VIEW v_family_plan_members AS
SELECT
    fp.plan_id,
    fp.plan_name,
    u.username AS plan_owner,
    COUNT(fm.user_id) AS total_members,
    fp.max_members,
    fp.max_members - COUNT(fm.user_id) AS available_slots
FROM family_plans fp
JOIN users u
    ON fp.owner_user_id = u.user_id
LEFT JOIN family_members fm
    ON fp.plan_id = fm.plan_id
GROUP BY
    fp.plan_id,
    fp.plan_name,
    u.username,
    fp.max_members; 
    
    SELECT *
FROM v_family_plan_members; 

CREATE OR REPLACE VIEW v_trending_today AS
SELECT
    t.track_id,
    t.title,
    COUNT(l.listen_id) AS plays_last_24_hours
FROM tracks t
JOIN listens l
    ON t.track_id = l.track_id
WHERE l.is_valid_play = TRUE
  AND l.listened_at >= NOW() - INTERVAL 24 HOUR
GROUP BY t.track_id, t.title; 

SELECT *
FROM v_trending_today
ORDER BY plays_last_24_hours DESC
LIMIT 10; 

SHOW FULL TABLES
WHERE Table_type = 'VIEW'; 

SELECT * FROM v_top_tracks_weekly;
SELECT * FROM v_user_listening_summary;
SELECT * FROM v_artist_stats;
SELECT * FROM v_playlist_details;
SELECT * FROM v_artist_royalties;
SELECT * FROM v_podcast_stats;
SELECT * FROM v_family_plan_members;
SELECT * FROM v_trending_today;  

--   index

CREATE INDEX idx_listens_user_date
ON listens(user_id, listened_at); 

CREATE INDEX idx_tracks_album
ON tracks(album_id); 

CREATE FULLTEXT INDEX idx_tracks_title_fulltext
ON tracks(title); 

CREATE INDEX idx_listens_track_date
ON listens(track_id, listened_at); 

CREATE INDEX idx_downloads_user_device
ON downloads(user_id, device_id); 

SHOW INDEX FROM royalties; 

CREATE INDEX idx_playlists_user
ON playlists(user_id); 


SHOW INDEX FROM listens;

SHOW INDEX FROM tracks;

SHOW INDEX FROM downloads;

SHOW INDEX FROM royalties;

SHOW INDEX FROM playlists; 

SELECT
    track_id,
    title
FROM tracks
WHERE MATCH(title)
AGAINST('Vikram' IN NATURAL LANGUAGE MODE); 

--  Stored Procedures

DELIMITER //

CREATE PROCEDURE sp_create_playlist(
    IN p_user_id INT,
    IN p_playlist_name VARCHAR(150)
)
BEGIN
    INSERT INTO playlists (user_id, playlist_name)
    VALUES (p_user_id, p_playlist_name);

    SELECT LAST_INSERT_ID() AS new_playlist_id;
END //

DELIMITER ; 

CALL sp_create_playlist(1, 'My Favorite Songs'); 

SELECT * FROM playlists; 

DELIMITER //

CREATE PROCEDURE sp_record_listen(
    IN p_user_id INT,
    IN p_track_id INT,
    IN p_listened_seconds INT
)
BEGIN
    INSERT INTO listens
    (user_id, track_id, listened_seconds)
    VALUES
    (p_user_id, p_track_id, p_listened_seconds);
END //

DELIMITER ; 
CALL sp_record_listen(1, 31, 45); 

SELECT *
FROM listens
ORDER BY listen_id DESC
LIMIT 5; 

DELIMITER //

CREATE PROCEDURE sp_top_n_charts(
    IN p_limit INT
)
BEGIN
    SELECT
        t.track_id,
        t.title,
        COUNT(l.listen_id) AS total_valid_plays
    FROM tracks t
    JOIN listens l
        ON t.track_id = l.track_id
    WHERE l.is_valid_play = TRUE
    GROUP BY t.track_id, t.title
    ORDER BY total_valid_plays DESC
    LIMIT p_limit;
END //

DELIMITER ; 

CALL sp_top_n_charts(10); 

DELIMITER //

CREATE PROCEDURE sp_recommend_tracks(
    IN p_user_id INT
)
BEGIN
    SELECT
        t.track_id,
        t.title,
        g.genre_name,
        t.play_count
    FROM tracks t
    JOIN genres g
        ON t.genre_id = g.genre_id
    WHERE t.genre_id IN (
        SELECT DISTINCT t2.genre_id
        FROM likes l
        JOIN tracks t2
            ON l.track_id = t2.track_id
        WHERE l.user_id = p_user_id
    )
    AND t.track_id NOT IN (
        SELECT track_id
        FROM likes
        WHERE user_id = p_user_id
    )
    ORDER BY t.play_count DESC;
END //

DELIMITER ; 

CALL sp_recommend_tracks(1); 

DELIMITER //

CREATE PROCEDURE sp_calculate_royalties(
    IN p_month DATE
)
BEGIN
    DECLARE v_start_date DATE;
    DECLARE v_end_date DATE;

    SET v_start_date =
        DATE_SUB(p_month, INTERVAL DAYOFMONTH(p_month) - 1 DAY);

    SET v_end_date =
        DATE_ADD(v_start_date, INTERVAL 1 MONTH);

    INSERT INTO royalties
    (
        artist_id,
        period,
        total_plays,
        royalty_amount,
        payment_status
    )
    SELECT
        a.artist_id,
        v_start_date,
        COUNT(l.listen_id),
        SUM(t.royalty_rate),
        'Pending'
    FROM listens l
    JOIN tracks t
        ON l.track_id = t.track_id
    JOIN albums a
        ON t.album_id = a.album_id
    WHERE l.is_valid_play = TRUE
      AND l.listened_at >= v_start_date
      AND l.listened_at < v_end_date
    GROUP BY a.artist_id

    ON DUPLICATE KEY UPDATE
        total_plays = VALUES(total_plays),
        royalty_amount = VALUES(royalty_amount);

END //

DELIMITER ; 

CALL sp_calculate_royalties('2026-11-01'); 

DELIMITER //

CREATE PROCEDURE sp_add_family_member(
    IN p_plan_id INT,
    IN p_user_id INT
)
BEGIN
    INSERT INTO family_members
    (plan_id, user_id)
    VALUES
    (p_plan_id, p_user_id);

    SELECT 'Family member added successfully' AS message;
END //

DELIMITER ; 

SELECT
    plan_id,
    user_id
FROM family_members
WHERE plan_id = 1;  

DROP PROCEDURE IF EXISTS sp_add_family_member;

DELIMITER //

CREATE PROCEDURE sp_add_family_member(
    IN p_plan_id INT,
    IN p_user_id INT
)
BEGIN
    IF EXISTS (
        SELECT 1
        FROM family_members
        WHERE plan_id = p_plan_id
          AND user_id = p_user_id
    ) THEN

        SELECT 'User is already a member of this family plan'
        AS message;

    ELSE

        INSERT INTO family_members (plan_id, user_id)
        VALUES (p_plan_id, p_user_id);

        SELECT 'Family member added successfully'
        AS message;

    END IF;
END //

DELIMITER ;

SELECT u.user_id, u.username
FROM users u
WHERE NOT EXISTS (
    SELECT 1
    FROM family_members fm
    WHERE fm.plan_id = 1
      AND fm.user_id = u.user_id
);

SELECT user_id, username
FROM users
ORDER BY user_id; 

SELECT u.user_id, u.username
FROM users u
WHERE NOT EXISTS (
    SELECT 1
    FROM family_members fm
    WHERE fm.plan_id = 1
      AND fm.user_id = u.user_id
); 

SELECT user_id, username
FROM users
ORDER BY user_id;
INSERT INTO users (username, email, password)
VALUES (
    'Suresh Kumar',
    'suresh@gmail.com',
    'Suresh@123'
); 

SELECT user_id, username
FROM users
ORDER BY user_id;

CALL sp_add_family_member(1, 6);
SELECT *
FROM family_members
WHERE plan_id = 1; 

DELIMITER //

CREATE PROCEDURE sp_download_track(
    IN p_user_id INT,
    IN p_track_id INT,
    IN p_device_id VARCHAR(100)
)
BEGIN
    INSERT INTO downloads
    (user_id, track_id, device_id)
    VALUES
    (p_user_id, p_track_id, p_device_id);

    SELECT 'Track downloaded successfully' AS message;
END //

DELIMITER ;

CALL sp_download_track(1, 31, 'Mobile_Android'); 
SELECT * FROM downloads;
SELECT * FROM download_logs;
DELIMITER //

CREATE PROCEDURE sp_generate_playlist_by_genre(
    IN p_user_id INT,
    IN p_genre_id INT
)
BEGIN
    DECLARE v_playlist_id INT;

    INSERT INTO playlists
    (user_id, playlist_name)
    VALUES
    (
        p_user_id,
        CONCAT('Genre Playlist ', p_genre_id)
    );

    SET v_playlist_id = LAST_INSERT_ID();

    INSERT INTO playlist_tracks
    (playlist_id, track_id)
    SELECT
        v_playlist_id,
        t.track_id
    FROM tracks t
    WHERE t.genre_id = p_genre_id;

    SELECT
        v_playlist_id AS playlist_id,
        'Playlist generated successfully' AS message;
END //

DELIMITER ; 

CALL sp_generate_playlist_by_genre(1, 1); 

SELECT *
FROM playlists
ORDER BY playlist_id DESC;

SELECT *
FROM playlist_tracks; 

SHOW PROCEDURE STATUS
WHERE Db = 'music_streaming_platform'; 

--  functions

USE music_streaming_platform;

DROP FUNCTION IF EXISTS fn_total_listen_minutes;

DELIMITER //

CREATE FUNCTION fn_total_listen_minutes(
    p_user_id INT
)
RETURNS DECIMAL(10,2)
READS SQL DATA
BEGIN
    DECLARE total_minutes DECIMAL(10,2);

    SELECT COALESCE(SUM(listened_seconds), 0) / 60
    INTO total_minutes
    FROM listens
    WHERE user_id = p_user_id;

    RETURN total_minutes;
END //

DELIMITER ;

SELECT
    user_id,
    username,
    fn_total_listen_minutes(user_id) AS total_minutes
FROM users;

DROP FUNCTION IF EXISTS fn_playlist_duration;

DELIMITER //

CREATE FUNCTION fn_playlist_duration(
    p_playlist_id INT
)
RETURNS BIGINT
READS SQL DATA
BEGIN
    DECLARE total_duration BIGINT;

    SELECT COALESCE(SUM(t.duration_seconds), 0)
    INTO total_duration
    FROM playlist_tracks pt
    JOIN tracks t
        ON pt.track_id = t.track_id
    WHERE pt.playlist_id = p_playlist_id;

    RETURN total_duration;
END //

DELIMITER ; 
SELECT fn_playlist_duration(1)
AS total_duration_seconds; 

SELECT
    playlist_id,
    playlist_name,
    fn_playlist_duration(playlist_id) AS duration_seconds,
    ROUND(fn_playlist_duration(playlist_id) / 60, 2)
        AS duration_minutes
FROM playlists; 

SHOW FUNCTION STATUS
WHERE Db = 'music_streaming_platform'; 

--   queries
	
-- Q1.  Show weekly top 20 tracks with the change in rank compared with the previous week. (RANK, LAG)
-------------------- ---------------------------------------------------------
SELECT
    track_id,
    title,
    week_start,
    weekly_plays,
    weekly_rank,
    previous_week_rank,
    CASE
        WHEN previous_week_rank IS NULL THEN 0
        ELSE CAST(previous_week_rank AS SIGNED)
             - CAST(weekly_rank AS SIGNED)
    END AS rank_change
FROM (
    SELECT
        ranked.*,
        LAG(weekly_rank) OVER (
            PARTITION BY track_id
            ORDER BY week_start
        ) AS previous_week_rank
    FROM (
        SELECT
            weekly_data.*,
            RANK() OVER (
                PARTITION BY week_start
                ORDER BY weekly_plays DESC
            ) AS weekly_rank
        FROM (
            SELECT
                t.track_id,
                t.title,
                DATE_SUB(
                    DATE(l.listened_at),
                    INTERVAL WEEKDAY(l.listened_at) DAY
                ) AS week_start,
                COUNT(*) AS weekly_plays
            FROM listens l
            JOIN tracks t
                ON l.track_id = t.track_id
            WHERE l.is_valid_play = 1
            GROUP BY
                t.track_id,
                t.title,
                week_start
        ) AS weekly_data
    ) AS ranked
) AS final_data
WHERE weekly_rank <= 20
ORDER BY week_start DESC, weekly_rank;

-- Q2.  Show genre growth month over month and the fastest growing genre. (CTE, LAG)
-------------------------------------- -----------------------------
SELECT
    current_data.genre_name,
    current_data.month_name,
    current_data.total_plays,
    COALESCE((
        SELECT COUNT(*)
        FROM listens l2
        JOIN tracks t2
            ON l2.track_id = t2.track_id
        WHERE t2.genre_id = current_data.genre_id
          AND l2.is_valid_play = 1
          AND l2.listened_at >= DATE_SUB(
              STR_TO_DATE(
                  CONCAT(current_data.month_name, '-01'),
                  '%Y-%m-%d'
              ),
              INTERVAL 1 MONTH
          )
          AND l2.listened_at < STR_TO_DATE(
              CONCAT(current_data.month_name, '-01'),
              '%Y-%m-%d'
          )
    ), 0) AS previous_month_plays,

    current_data.total_plays - COALESCE((
        SELECT COUNT(*)
        FROM listens l2
        JOIN tracks t2
            ON l2.track_id = t2.track_id
        WHERE t2.genre_id = current_data.genre_id
          AND l2.is_valid_play = 1
          AND l2.listened_at >= DATE_SUB(
              STR_TO_DATE(
                  CONCAT(current_data.month_name, '-01'),
                  '%Y-%m-%d'
              ),
              INTERVAL 1 MONTH
          )
          AND l2.listened_at < STR_TO_DATE(
              CONCAT(current_data.month_name, '-01'),
              '%Y-%m-%d'
          )
    ), 0) AS monthly_growth

FROM (
    SELECT
        g.genre_id,
        g.genre_name,
        DATE_FORMAT(l.listened_at, '%Y-%m') AS month_name,
        COUNT(*) AS total_plays
    FROM listens l
    JOIN tracks t
        ON l.track_id = t.track_id
    JOIN genres g
        ON t.genre_id = g.genre_id
    WHERE l.is_valid_play = 1
    GROUP BY
        g.genre_id,
        g.genre_name,
        DATE_FORMAT(l.listened_at, '%Y-%m')
) AS current_data

WHERE current_data.month_name = (
    SELECT MAX(DATE_FORMAT(listened_at, '%Y-%m'))
    FROM listens
    WHERE is_valid_play = 1
)
ORDER BY monthly_growth DESC
LIMIT 1;

-- Q3.  Compute monthly royalty for each artist using valid plays and per-play rates by plan. (joins, aggregation, function)
-------------------------- ----
SELECT
    a.artist_id,
    a.artist_name,
    u.plan_type,
    DATE_FORMAT(l.listened_at, '%Y-%m') AS royalty_month,
    COUNT(l.listen_id) AS valid_plays,
    SUM(t.royalty_rate) AS total_royalty
FROM listens l
JOIN users u
    ON l.user_id = u.user_id
JOIN tracks t
    ON l.track_id = t.track_id
JOIN albums al
    ON t.album_id = al.album_id
JOIN artists a
    ON al.artist_id = a.artist_id
WHERE l.is_valid_play = 1
GROUP BY
    a.artist_id,
    a.artist_name,
    u.plan_type,
    DATE_FORMAT(l.listened_at, '%Y-%m')
ORDER BY royalty_month, total_royalty DESC;

-- Q4. For a given track find other tracks liked by users who liked it, ranked by number of common likers. (self join, GROUP BY)
------------------------ ------------
SELECT
    t.track_id,
    t.title,
    COUNT(DISTINCT l1.user_id) AS common_likers
FROM likes l1
JOIN likes l2
    ON l1.user_id = l2.user_id
JOIN tracks t
    ON l2.track_id = t.track_id
WHERE l1.track_id = 2
  AND l2.track_id <> 2
GROUP BY
    t.track_id,
    t.title
ORDER BY common_likers DESC; 

-- step -1 
SELECT * FROM likes
ORDER BY user_id, track_id;
-- step -2
SELECT
    track_id,
    COUNT(DISTINCT user_id) AS total_likers
FROM likes
GROUP BY track_id
ORDER BY total_likers DESC;

-- final 
SELECT
    t.track_id,
    t.title,
    COUNT(DISTINCT l1.user_id) AS common_likers
FROM likes l1
JOIN likes l2
    ON l1.user_id = l2.user_id
JOIN tracks t
    ON l2.track_id = t.track_id
WHERE l1.track_id = 31
  AND l2.track_id <> 31
GROUP BY
    t.track_id,
    t.title
ORDER BY common_likers DESC;

-- Q5.Show average listening minutes per user by plan and list users in the top decile. (NTILE, aggregation)
----------------------- 
SELECT
    user_id,
    username,
    plan_type,
    total_listening_minutes,
    average_plan_minutes,
    user_decile
FROM (
    SELECT
        user_data.*,

        AVG(total_listening_minutes) OVER (
            PARTITION BY plan_type
        ) AS average_plan_minutes,

        NTILE(10) OVER (
            ORDER BY total_listening_minutes DESC
        ) AS user_decile

    FROM (
        SELECT
            u.user_id,
            u.username,
            u.plan_type,
            ROUND(
                COALESCE(SUM(l.listened_seconds), 0) / 60,
                2
            ) AS total_listening_minutes
        FROM users u
        LEFT JOIN listens l
            ON u.user_id = l.user_id
        GROUP BY
            u.user_id,
            u.username,
            u.plan_type
    ) AS user_data
) AS final_data
WHERE user_decile = 1
ORDER BY total_listening_minutes DESC;
-- Q6. Show the 10 longest playlists by total duration and the share of each genre inside them. (SUM, ratio)
-----------------  -----
SELECT
    ranked.playlist_id,
    ranked.playlist_name,
    ranked.genre_name,
    ranked.total_duration,
    ranked.genre_duration,

    ROUND(
        ranked.genre_duration * 100.0 /
        NULLIF(ranked.total_duration, 0),
        2
    ) AS genre_percentage

FROM (
    SELECT
        totals.*,
        DENSE_RANK() OVER (
            ORDER BY totals.total_duration DESC
        ) AS playlist_rank

    FROM (
        SELECT
            genre_data.*,

            SUM(genre_data.genre_duration) OVER (
                PARTITION BY genre_data.playlist_id
            ) AS total_duration

        FROM (
            SELECT
                p.playlist_id,
                p.playlist_name,
                g.genre_name,
                SUM(t.duration_seconds) AS genre_duration
            FROM playlists p
            JOIN playlist_tracks pt
                ON p.playlist_id = pt.playlist_id
            JOIN tracks t
                ON pt.track_id = t.track_id
            JOIN genres g
                ON t.genre_id = g.genre_id
            GROUP BY
                p.playlist_id,
                p.playlist_name,
                g.genre_id,
                g.genre_name
        ) AS genre_data

    ) AS totals

) AS ranked

WHERE ranked.playlist_rank <= 10
ORDER BY
    ranked.total_duration DESC,
    ranked.playlist_name,
    ranked.genre_name;
-- Q7. Show podcast completion rate per episode and list episodes where less than 40 percent listened to the end. (ratio, HAVING)
---------- ---------
SELECT
    e.episode_id,
    e.episode_name,

    COUNT(pl.podcast_listen_id) AS total_listens,

    SUM(
        CASE
            WHEN pl.completed = 1 THEN 1
            ELSE 0
        END
    ) AS completed_listens,

    ROUND(
        SUM(
            CASE
                WHEN pl.completed = 1 THEN 1
                ELSE 0
            END
        ) * 100.0 /
        COUNT(pl.podcast_listen_id),
        2
    ) AS completion_percentage

FROM episodes e
JOIN podcast_listens pl
    ON e.episode_id = pl.episode_id

GROUP BY
    e.episode_id,
    e.episode_name

HAVING completion_percentage < 40
ORDER BY completion_percentage ASC;

-- Q8. A user listens for 20 seconds and another for 35 seconds. Show only the second counted as a valid play and royalty updated. (AFTER INSERT trigger, IF)
----------------
INSERT INTO listens
    (user_id, track_id, listened_seconds)
VALUES
    (1, 31, 20),
    (1, 32, 35);

SELECT
    l.listen_id,
    l.user_id,
    t.title,
    l.listened_seconds,
    l.is_valid_play
FROM listens l
JOIN tracks t
    ON l.track_id = t.track_id
WHERE l.user_id = 1
  AND l.track_id IN (31, 32)
ORDER BY l.listen_id DESC;
-- Q9. A family plan owner adds a seventh member. Show the trigger blocking it. (BEFORE INSERT trigger, COUNT)
----------------------------
INSERT INTO family_members
    (plan_id, user_id)
VALUES
    (1, 7);
SELECT plan_id, max_members
FROM family_plans
WHERE plan_id = 1;

SELECT plan_id, max_members
FROM family_plans
WHERE plan_id = 1;

-- Q10. A user adds the same track twice to a playlist. Show the UNIQUE key rejecting the duplicate with a clear message. (UNIQUE, handler)
-----------------
-- First insertion
INSERT INTO playlist_tracks
    (playlist_id, track_id)
VALUES
    (1, 1);

-- Duplicate insertion
INSERT INTO playlist_tracks
    (playlist_id, track_id)
VALUES
    (1, 1);

DROP PROCEDURE IF EXISTS sp_add_track_to_playlist;

DELIMITER //

CREATE PROCEDURE sp_add_track_to_playlist(
    IN p_playlist_id INT,
    IN p_track_id INT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        SELECT
            'Track already exists or could not be added'
            AS message;
    END;

    INSERT INTO playlist_tracks
        (playlist_id, track_id)
    VALUES
        (p_playlist_id, p_track_id);

    SELECT 'Track added successfully' AS message;
END //

DELIMITER ;

INSERT INTO playlist_tracks
    (playlist_id, track_id)
VALUES
    (61, 31);
    
CALL sp_add_track_to_playlist(1, 1);
CALL sp_add_track_to_playlist(1, 1); 

-- Q11. A free user listens to five tracks in a row. Show an ad event logged after the fifth and the counter reset. (trigger, counter)
------------------------------------------------------
DROP TRIGGER IF EXISTS trg_free_user_ads;

DELIMITER //

CREATE TRIGGER trg_free_user_ads
AFTER INSERT ON listens
FOR EACH ROW
BEGIN

    IF (
        SELECT plan_type
        FROM users
        WHERE user_id = NEW.user_id
    ) = 'Free' THEN

        UPDATE users
        SET tracks_since_ad = tracks_since_ad + 1
        WHERE user_id = NEW.user_id;

        IF (
            SELECT tracks_since_ad
            FROM users
            WHERE user_id = NEW.user_id
        ) >= 5 THEN

            INSERT INTO ad_events
                (user_id, tracks_before_ad)
            VALUES
                (NEW.user_id, 5);

            UPDATE users
            SET tracks_since_ad = 0
            WHERE user_id = NEW.user_id;

        END IF;

    END IF;

END //

DELIMITER ;

SELECT
    user_id,
    username,
    tracks_since_ad
FROM users
WHERE user_id = 1;

SELECT *
FROM ad_events
WHERE user_id = 1
ORDER BY ad_id DESC; 

-- Q12. Run the monthly royalty procedure for 3 months of data and show payouts per artist with no double payment if it is run twice. (procedure, idempotent logic)
----------------------------------------------------------------
DROP PROCEDURE IF EXISTS sp_calculate_royalties;

DELIMITER //

CREATE PROCEDURE sp_calculate_royalties(IN p_month DATE)
BEGIN

    INSERT INTO royalties
        (artist_id, period, total_plays,
         royalty_amount, payment_status)

    SELECT
        a.artist_id,
        p_month,
        COUNT(l.listen_id),
        SUM(t.royalty_rate),
        'Pending'

    FROM listens l

    JOIN tracks t
        ON l.track_id = t.track_id

    JOIN albums a
        ON t.album_id = a.album_id

    WHERE l.is_valid_play = 1
      AND l.listened_at >= p_month
      AND l.listened_at < DATE_ADD(
          p_month,
          INTERVAL 1 MONTH
      )

    GROUP BY a.artist_id

    ON DUPLICATE KEY UPDATE
        total_plays = VALUES(total_plays),
        royalty_amount = VALUES(royalty_amount);

END //

DELIMITER ;

CALL sp_calculate_royalties('2026-01-01');

CALL sp_calculate_royalties('2026-02-01');

CALL sp_calculate_royalties('2026-11-01');

SELECT
    r.artist_id,
    a.artist_name,
    r.period,
    r.total_plays,
    r.royalty_amount,
    r.payment_status 
FROM royalties r
JOIN artists a
    ON r.artist_id = a.artist_id
WHERE r.period IN (
    '2026-01-01',
    '2026-02-01',
    '2026-11-01'
)
ORDER BY
    r.period,
    r.artist_id;
    
    
CALL sp_calculate_royalties('2026-01-01');

CALL sp_calculate_royalties('2026-02-01');

CALL sp_calculate_royalties('2026-11-01');