USE dating_app;


-- 1. Adding users (Total 6 user)

INSERT INTO users (email, password_hash, registration_date) VALUES
('emre.karahan@gmail.com', 'hash_101', '2026-01-12'),    -- 1	
('selin.yildiz@gmail.com', 'hash_102', '2026-01-18'),    -- 2 
('lukas.weber@gmail.com', 'hash_103', '2026-02-02'),     -- 3 
('hannah.schmidt@yahoo.de', 'hash_104', '2026-02-10'),   -- 4
('anna.gruber@gmail.com', 'hash_105', '2026-02-15'),     -- 5
('mateo.silva@hotmail.com', 'hash_106', '2026-02-25'),   -- 6
('kerem.ozkan@gmail.com', 'hash_107', '2026-03-01');      -- 7:


-- 2. Adding locations

INSERT INTO locations (city_name, country) VALUES
('Istanbul', 'Turkey'),     -- 1
('Izmir', 'Turkey'),        -- 2
('Berlin', 'Germany'),      -- 3
('Vienna', 'Austria'),      -- 4
('Amsterdam', 'Netherlands'), -- 5
('Paris', 'France');          -- 6


-- 3. Adding profiles 

INSERT INTO profiles (user_id, first_name, date_of_birth, gender, bio, location_id) VALUES
(1, 'Emre', '2003-04-19', 'Male', 'I like computer programming and drinking coffee.', 1),
(2, 'Selin', '2004-09-11', 'Female', 'Listening music walking in the beach.', 2),
(3, 'Lukas', '2002-07-25', 'Male', 'Interested in running and exploring berlin.', 3),
(4, 'Hannah', '2003-12-03', 'Female', 'Reading books and drinking filter coffee.', 3),
(5, 'Anna', '2004-02-14', 'Female', 'Classical music museums and traveling.', 4),
(6, 'Mateo', '2001-11-29', 'Male', 'Riding bike going to cinema.', 5),
(7, 'Kerem', '2003-08-10', 'Male', NULL, 1); 

-- 4. Adding Photos
INSERT INTO photos (user_id, photo_url) VALUES
(1, 'https://example.com/photos/emre1.jpg'),
(2, 'https://example.com/photos/selin1.jpg'),
(2, 'https://example.com/photos/selin2.jpg'),
(3, 'https://example.com/photos/lukas1.jpg'),
(4, 'https://example.com/photos/hannah1.jpg'),
(5, 'https://example.com/photos/anna1.jpg'),
(6, 'https://example.com/photos/mateo1.jpg');

-- 5. Adding likes
INSERT INTO likes (sender_id, receiver_id, like_date) VALUES
(1, 2, '2026-02-16'),
(2, 1, '2026-02-16'), 
(3, 4, '2026-02-18'),
(4, 3, '2026-02-18'), 
(1, 5, '2026-02-20'),
(5, 1, '2026-02-21'), 
(6, 4, '2026-02-26'),
(7, 2, '2026-03-02');


-- 6. adding matches

INSERT INTO matches (user1_id, user2_id, match_date) VALUES
(1, 2, '2026-02-16'), -- Emre & Selin
(3, 4, '2026-02-18'), -- Lukas & Hannah
(1, 5, '2026-02-21'); -- Emre & Anna


-- 7. Adding messages

INSERT INTO messages (match_id, sender_id, message_text, sent_at) VALUES
(1, 1, 'Hey Selin Hows izmirs wather?', '2026-02-16 18:10:00'),
(1, 2, 'Hey emre really good how are u?', '2026-02-16 18:15:00'),
(2, 3, 'Hey Hannah do u know place to hangout in kreuzberg?', '2026-02-18 12:05:00'),
(2, 4, 'Hi Lukas yes i know very good places i can suggest.', '2026-02-18 12:20:00'),
(3, 5, 'Hallo Emre how ur vienna holiday ', '2026-02-21 16:45:00');


SELECT * FROM users;
SELECT * FROM matches;
