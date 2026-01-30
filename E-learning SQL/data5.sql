	-- Analyse de la lenteur avec 'EXPLAIN'
	-- 1. Recherche d'un user par email
EXPLAIN SELECT * FROM users WHERE email = 'grace@example.com';

	-- 2. Recherche de paiements par date
EXPLAIN SELECT * FROM payments WHERE paid_at > '2024-01-01';

	-- 3. Recherche des inscrits pour un cours spécifique
EXPLAIN SELECT * FROM enrollments WHERE course_id = 1;

	-- Créer des indexes (solutions)
	-- Index sur l'email (pour la recherche rapide de compte)
CREATE INDEX idx_users_email ON users(email);

	-- Index sur la date de paiement (pour les bilans financiers)
CREATE INDEX idx_payments_date ON payments(paid_at);

	-- Index composite sur les inscriptions (pour filtrer par cours ET élève)
CREATE INDEX idx_enrollments_course_user ON enrollments(course_id, user_id);