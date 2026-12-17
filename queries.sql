USE dating_app;

-- 1. Filter
SELECT * FROM users
WHERE email LIKE '%@gmail.com';

SELECT first_name, gender, bio
FROM profiles
WHERE gender IN ('Female') AND date_of_birth BETWEEN '2003-01-01' AND '2005-12-31';

-- 2. Date and string functions
SELECT 
    UPPER(first_name) AS name_upper,
    CONCAT(first_name, ' (', gender, ')') AS profile_tag,
    YEAR(date_of_birth) AS birth_year
FROM profiles;

SELECT message_text, sent_at, DATEDIFF(NOW(), sent_at) AS days_ago
FROM messages
ORDER BY sent_at DESC;

-- 3. Case usage
SELECT first_name,
CASE
    WHEN bio IS NULL THEN 'No Bio'
    WHEN LENGTH(bio) < 30 THEN 'Short Bio'
    ELSE 'Detailed Bio'
END AS bio_status
FROM profiles;

-- 4.Usage of join
SELECT p.first_name, u.email, l.city_name, l.country
FROM profiles p
JOIN users u ON p.user_id = u.user_id
JOIN locations l ON p.location_id = l.location_id;


-- 5. group by having
SELECT l.city_name, COUNT(p.profile_id) AS total_users
FROM locations l
JOIN profiles p ON l.location_id = p.location_id
GROUP BY l.location_id, l.city_name, l.country
HAVING total_users >= 2
ORDER BY total_users DESC;


-- 6. Left join
SELECT u.user_id, u.email, p.first_name
FROM users u
JOIN profiles p ON u.user_id = p.user_id
LEFT JOIN photos ph ON u.user_id = ph.user_id
WHERE ph.photo_id IS NULL;


-- 7.Chat queries
SELECT 
    m.match_id,
    p.first_name AS sender_name,
    msg.message_text,
    msg.sent_at
FROM messages msg
JOIN matches m ON msg.match_id = m.match_id
JOIN profiles p ON msg.sender_id = p.user_id
ORDER BY msg.sent_at ASC;


-- 8. Not exist 
SELECT u.user_id, u.email
FROM users u
JOIN profiles p ON u.user_id = p.user_id
WHERE NOT EXISTS (
    SELECT 1 FROM likes l WHERE l.receiver_id = u.user_id
);

-- 9. Self join(finding matches)
SELECT 
    p1.first_name AS user_1,
    p2.first_name AS user_2,
    l1.like_date AS user1_liked_at,
    l2.like_date AS user2_liked_at
FROM likes l1
JOIN likes l2 ON l1.sender_id = l2.receiver_id AND l1.receiver_id = l2.sender_id
JOIN profiles p1 ON l1.sender_id = p1.user_id
JOIN profiles p2 ON l1.receiver_id = p2.user_id
WHERE l1.sender_id < l1.receiver_id;



-- 10. Crud
INSERT INTO users (email, password_hash, registration_date)
VALUES ('test.user@gmail.com', 'hash_999', '2026-03-10');


SELECT * FROM users WHERE email = 'test.user@gmail.com';


UPDATE profiles
SET bio = 'updated bio!!'
WHERE user_id = 7;


DELETE FROM users
WHERE email = 'test.user@gmail.com';


-- 11. Constraint Tests


INSERT INTO likes (sender_id, receiver_id, like_date) VALUES (1, 1, '2026-03-10');


INSERT INTO matches (user1_id, user2_id, match_date) VALUES (5, 2,'2026-03-10');

