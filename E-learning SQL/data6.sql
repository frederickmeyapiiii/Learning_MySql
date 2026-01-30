	-- Simulation d'une erreur et utilisation d'un bouton d'urgence (ROLLBACK)
	-- 1. Début de la transaction (mode brouillon)
START TRANSACTION;

	-- 2. On fait une bêtise : un paiement énorme pour l'user 2
INSERT INTO payments (user_id, amount) 
VALUES (2, 9999.99);

	-- 3. ANNULATION ! On déchire le brouillon.
ROLLBACK;

	-- 4. Preuve que ça a disparu
SELECT * FROM payments WHERE amount = 9999.99;

	-- Création d'un checkpoint en cas d'erreur pour ne pas perdre son travail avec (SAVEPOINT)
	-- Commande pour verifier la trransaction (SELECT * FROM payments WHERE user_id = 3 AND amount = 10.00;)
    
	-- 1. Début de la transaction
START TRANSACTION;

	-- 2. Action valide : User 3 paie 10€
INSERT INTO payments (user_id, amount) VALUES (3, 10.00);

	-- 3. CRÉATION DU CHECKPOINT (On sauvegarde la progression ici)
SAVEPOINT avant_erreur;

	-- 4. Action invalide : On tente de facturer l'utilisateur 999 (qui n'existe pas)
	-- Cette ligne va provoquer une erreur 
INSERT INTO payments (user_id, amount) VALUES (999, 100.00);

	-- 5. Réparation : On annule seulement ce qui s'est passé après le checkpoint
ROLLBACK TO avant_erreur;

	-- 6. On valide tout ce qui reste (donc le paiement de l'étape 2)
COMMIT;