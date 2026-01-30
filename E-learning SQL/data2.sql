	-- Objectif : savoir quel cours a le plus de success dans notre base de données.
	-- Procéder : Recupérer le titre du cours dans la table 'courses' et compter le nombre de fois qu'il apparait dans 'enrollments'
SELECT 
    c.titre, 
    COUNT(e.user_id) AS nb_inscrits
FROM courses c
JOIN enrollments e ON c.id = e.course_id
GROUP BY c.titre
ORDER BY nb_inscrits DESC;

	-- Recherche du cours le plus rentable
    -- On calcul la somme d'argent dépensé par chaque utilisateur inscrit a chaque cours et on affiche la somme total par ordre descroissant
SELECT 
    c.titre, 
    SUM(p.amount) AS revenu_total
FROM courses c
JOIN enrollments e ON c.id = e.course_id
JOIN payments p ON e.user_id = p.user_id
GROUP BY c.titre
ORDER BY revenu_total DESC;

	-- On identifie l'utilsateur qui a fait le plus d'achat
SELECT 
    user_id, 
    COUNT(*) AS nombre_paiements
FROM payments
GROUP BY user_id
HAVING nombre_paiements >= 2;

	-- On recherche des utilsateurs qui n'ont pas encore fait de paiement
SELECT u.nom
FROM users u
LEFT JOIN payments p ON u.id = p.user_id
WHERE p.id IS NULL;


	-- On recherche sur quels cours les utilisateurs sont bien avancés et et les quels sont a la traine
SELECT 
    c.titre, 
    AVG(e.progress) AS avg_progress
FROM courses c
JOIN enrollments e ON c.id = e.course_id
GROUP BY c.titre;

	-- On recherche les utilisateurs qui on une progression inferieur a 25%
SELECT 
    u.nom, 
    c.titre, 
    e.progress
FROM users u
JOIN enrollments e ON u.id = e.user_id
JOIN courses c ON e.course_id = c.id
WHERE e.progress < 25;

	-- On recherche les cours avec une mauvaise moyenne et au mois avec 3 utilisateurs inscrits a ce cours
SELECT 
    c.titre, 
    AVG(e.progress) AS moyenne_classe,
    COUNT(e.user_id) AS nombre_inscrits
FROM courses c
JOIN enrollments e ON c.id = e.course_id
GROUP BY c.titre
HAVING AVG(e.progress) < 50 
   AND COUNT(e.user_id) >= 3;
   
	-- On recherche les utilisateurs bloqués sur des cours avec une progression de moins 25%
SELECT 
    u.nom AS etudiant, 
    c.titre AS cours, 
    e.progress
FROM users u
JOIN enrollments e ON u.id = e.user_id
JOIN courses c ON e.course_id = c.id
WHERE e.progress < 25;