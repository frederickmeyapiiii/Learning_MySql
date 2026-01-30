	-- Création d'une liste des utilisateurs actifs
CREATE VIEW v_active_users AS
SELECT DISTINCT u.id, u.nom, u.email
FROM users u
JOIN enrollments e ON u.id = e.user_id;


	-- Creation d'un tableau de bord automatique pour le chiffre d'affaire
CREATE VIEW v_monthly_revenue AS
SELECT 
    DATE_FORMAT(paid_at, '%Y-%m') AS mois, 
    SUM(amount) AS chiffre_affaires
FROM payments
GROUP BY DATE_FORMAT(paid_at, '%Y-%m');


	-- Créer un tableau pour les cours les plus suivis et une commande pour les mettre a jours a chaque consultation
    -- SELECT * FROM v_popular_courses; (commande pour consulter les cours les plus suivis)
CREATE VIEW v_popular_courses AS
SELECT 
    c.titre, 
    COUNT(e.user_id) AS nb_inscrits
FROM courses c
JOIN enrollments e ON c.id = e.course_id
GROUP BY c.titre
ORDER BY nb_inscrits DESC;