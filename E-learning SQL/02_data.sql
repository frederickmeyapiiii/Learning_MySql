INSERT INTO users (nom, email) VALUES   -- Insertion de 10 utilisateurs dans la tables 'users'
('Babikir', 'babikir@example.com'),
('Fedi', 'fedi@example.com'),
('Armend', 'armend@example.com'),
('Serge', 'serge@example.com'),
('Cherif', 'cherif@example.com'),
('Fabien', 'fabien@example.com'),
('Herman', 'herman@example.com'),
('Sergie', 'sergie@example.com'),
('Grace', 'grace@example.com'),
('Monreau', 'monreau@example.com');

INSERT INTO courses (titre, prix) VALUES  -- Insertion des formations et des prix de chaque formation
('Introduction au SQL', 19.99),
('Python pour débutants', 29.99),
('Développement Web Avancé', 49.99),
('Data Science avec R', 39.99),
('Marketing Digital', 15.50),
('Gestion de Projet', 25.00);

INSERT INTO enrollments (user_id, course_id, progress) VALUES  -- Insertion des utilisateurs a un cours et sa progression
(1, 1, 10), (1, 2, 50), 
(2, 1, 100),
(3, 3, 0), (3, 4, 20),
(4, 1, 90), 
(5, 5, 5), (5, 6, 10),
(6, 2, 30),
(7, 3, 60),
(8, 4, 75),
(9, 1, 100), (9, 5, 100),
(10, 6, 15), (10, 2, 45);

INSERT INTO payments (user_id, amount) VALUES  -- Insertion des paiements pour des utilisateurs et le montant dépensé 
(1, 19.99), (1, 29.99),
(2, 19.99),
(3, 49.99),
(4, 19.99),
(5, 15.50),
(6, 29.99),
(8, 39.99),
(9, 19.99), (9, 15.50),
(10, 25.00);
