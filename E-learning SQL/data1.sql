	-- Comptage dans chacune des tables que nous avons crée
SELECT COUNT(*) as total_users FROM users;
SELECT COUNT(*) as total_courses FROM courses;
SELECT COUNT(*) as total_enrollments FROM enrollments;
SELECT COUNT(*) as total_payments FROM payments;

	-- Vérification dans la table enrollments si un élément de 'progress' est superieur a 100 ou inferieur a 0
SELECT * FROM enrollments 
WHERE progress < 0 OR progress > 100;

	-- 
SELECT e.* FROM enrollments e
LEFT JOIN users u ON e.user_id = u.id
WHERE u.id IS NULL;

	-- On vérifie s'il existe un montant nul ou négatif
SELECT * FROM payments 
WHERE amount <= 0;

