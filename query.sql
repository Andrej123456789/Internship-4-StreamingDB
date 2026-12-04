/* 1. query */
SELECT t.* FROM title t
JOIN title_genre tg ON t.id_title = tg.id_title
JOIN genre g ON tg.id_genre = g.id_genre
WHERE g.genre_name LIKE '%Horror%'
AND t.release_year = 2025;

/* 2. query */
SELECT
    p.person_name,
    p.surname,
    t.title_name,
    tr.title_role_name
FROM title_role tr
JOIN person p ON tr.id_person = p.id_person
JOIN title t ON tr.id_title = t.id_title
WHERE t.title_type = 'movie';

/* 3. query */
SELECT * FROM title WHERE release_year = 2025;

/* 4. query */
SELECT * FROM title WHERE _age_limit = 'U18';

/* 5. query */
SELECT * FROM episode WHERE duration > 2.0;

/* 6. query */
SELECT * FROM title WHERE trailer = true;

/* 7. query */
SELECT * FROM person WHERE EXTRACT (YEAR FROM birth) <= 1985;

/* 8. query */
SELECT * FROM person WHERE active = true;

/* 9. query */
SELECT * FROM streaming_user WHERE city = 'Split';

/* 10. query */
SELECT * FROM streaming_user WHERE email LIKE '%@gmail.com';

/* 11. query */
SELECT * FROM streaming_user WHERE birth >= CURRENT_DATE - INTERVAL '25 years';

/* 12. query */
SELECT * FROM streaming_subscription WHERE total_price > 12;

/* 13. query */
SELECT * FROM subscription_plan WHERE subscription_plan_name = 'premium';

/* 14. query */
SELECT * FROM streaming_subscription WHERE _status = 'active';

/* 15. query */
SELECT * FROM employee WHERE NDA = true;

/* 16. query */
SELECT title_name, country FROM title WHERE COUNTRY = 'Germany' ORDER BY title_name ASC;

/* 17. query */
SELECT
    t.title_name,
    COUNT(e.id_episode) AS broj_epizoda
FROM title t
LEFT JOIN season s ON t.id_title = s.id_title
LEFT JOIN episode e ON s.id_season = e.id_season
GROUP BY t.id_title, t.title_name
ORDER BY t.title_name ASC;
