-- =========================================
-- universite_dev_full.sql
-- Setup + sample data for universite_dev


DROP DATABASE IF EXISTS universite_dev;
DROP DATABASE IF EXISTS universite_prod;

CREATE DATABASE universite_dev CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE universite_prod CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE universite_dev;

-- Tables
DROP TABLE IF EXISTS INSCRIPTION;
DROP TABLE IF EXISTS COURS;
DROP TABLE IF EXISTS ETUDIANT;

CREATE TABLE ETUDIANT (
  id_etudiant INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(100) NOT NULL,
  prenom VARCHAR(100) NOT NULL,
  email VARCHAR(150) UNIQUE,
  date_naissance DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE COURS (
  id_cours INT AUTO_INCREMENT PRIMARY KEY,
  code_cours VARCHAR(20) NOT NULL UNIQUE,
  libelle VARCHAR(150) NOT NULL,
  credits INT NOT NULL DEFAULT 3,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE INSCRIPTION (
  id_inscription INT AUTO_INCREMENT PRIMARY KEY,
  id_etudiant INT NOT NULL,
  id_cours INT NOT NULL,
  date_inscription DATE NOT NULL,
  statut ENUM('ACTIVE','ANNULEE') DEFAULT 'ACTIVE',
  CONSTRAINT fk_insc_etudiant FOREIGN KEY (id_etudiant) REFERENCES ETUDIANT(id_etudiant),
  CONSTRAINT fk_insc_cours FOREIGN KEY (id_cours) REFERENCES COURS(id_cours)
) ENGINE=InnoDB;

-- Sample data
INSERT INTO ETUDIANT (nom, prenom, email, date_naissance) VALUES
('El Amrani', 'Sara', 'sara.elamrani@example.com', '2001-03-11'),
('Benali', 'Youssef', 'youssef.benali@example.com', '2000-08-22'),
('Haddad', 'Imane', 'imane.haddad@example.com', '2002-01-05'),
('Karimi', 'Omar', 'omar.karimi@example.com', '2001-12-17');

INSERT INTO COURS (code_cours, libelle, credits) VALUES
('INFO101', 'Introduction à l’informatique', 4),
('BD202', 'Bases de données avancées', 3),
('WEB150', 'Développement Web', 3);

INSERT INTO INSCRIPTION (id_etudiant, id_cours, date_inscription, statut) VALUES
(1, 1, '2024-10-01', 'ACTIVE'),
(1, 2, '2025-02-10', 'ACTIVE'),
(2, 2, '2025-01-15', 'ACTIVE'),
(3, 3, '2024-12-20', 'ANNULEE'),
(4, 1, '2025-03-02', 'ACTIVE');

-- Optional: a view (works like a simple "routine-like" object for learning exports)
DROP VIEW IF EXISTS V_INSCRIPTIONS_DETAILS;
CREATE VIEW V_INSCRIPTIONS_DETAILS AS
SELECT i.id_inscription, e.nom, e.prenom, c.code_cours, c.libelle, i.date_inscription, i.statut
FROM INSCRIPTION i
JOIN ETUDIANT e ON e.id_etudiant = i.id_etudiant
JOIN COURS c ON c.id_cours = i.id_cours;

-- End
SELECT 'universite_dev ready' AS status;



this is it a bit different.
