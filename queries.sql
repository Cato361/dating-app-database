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