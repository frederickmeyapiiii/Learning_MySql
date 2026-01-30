	-- On recherche les dépenses effectuées par chaque utilisateur
SELECT 
    user_id, 
    SUM(amount) AS total_spent
FROM payments
GROUP BY user_id;


	-- On recherche des utilisateurs qui ont dépensés plus que la moyenne que nous estimerons a 50%
SELECT 
    user_id, 
    SUM(amount) AS total_spent
FROM payments
GROUP BY user_id
HAVING total_spent > (
    SELECT SUM(amount) / COUNT(DISTINCT user_id) 
    FROM payments
);

	-- On filtre le cours et la moyenne selon le prix
SELECT * FROM courses 
WHERE prix > (
    SELECT AVG(prix) 
    FROM courses
);


	-- On recherche a lister les utilisateurs qui sont les plus actifs
SELECT * FROM users 
WHERE id IN (
    SELECT user_id 
    FROM enrollments 
    GROUP BY user_id 
    HAVING COUNT(course_id) >= 2
);


SELECT * FROM courses 
WHERE id IN (SELECT course_id FROM enrollments) -- Condition 1 : Le cours a des inscrits
AND id NOT IN (                                  -- Condition 2 : EXCLURE les cours "payés"
    SELECT DISTINCT e.course_id 
    FROM enrollments e
    JOIN payments p ON e.user_id = p.user_id
);