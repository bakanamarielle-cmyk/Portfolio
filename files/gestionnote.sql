-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : localhost:8889
-- Généré le : sam. 13 juin 2026 à 11:20
-- Version du serveur : 8.0.40
-- Version de PHP : 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `gestionnote`
--

-- --------------------------------------------------------

--
-- Structure de la table `Composer`
--

CREATE TABLE `Composer` (
  `Matricule` varchar(20) NOT NULL,
  `NumEp` varchar(20) NOT NULL,
  `Note` decimal(5,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `Composer`
--

INSERT INTO `Composer` (`Matricule`, `NumEp`, `Note`) VALUES
('ET123', 'EP01', 14.50),
('ET123', 'EP02', 17.00);

-- --------------------------------------------------------

--
-- Structure de la table `Epreuve`
--

CREATE TABLE `Epreuve` (
  `NumEp` varchar(20) NOT NULL,
  `DateEp` date DEFAULT NULL,
  `CodeMat` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `Epreuve`
--

INSERT INTO `Epreuve` (`NumEp`, `DateEp`, `CodeMat`) VALUES
('EP01', '2025-06-20', 'MAT001'),
('EP02', '2025-06-25', 'MAT002');

-- --------------------------------------------------------

--
-- Structure de la table `Etudiant`
--

CREATE TABLE `Etudiant` (
  `Matricule` varchar(20) NOT NULL,
  `Nom` varchar(50) DEFAULT NULL,
  `Prenom` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `Etudiant`
--

INSERT INTO `Etudiant` (`Matricule`, `Nom`, `Prenom`) VALUES
('ET123', 'Bakana', 'Marielle');

-- --------------------------------------------------------

--
-- Structure de la table `Matiere`
--

CREATE TABLE `Matiere` (
  `CodeMat` varchar(20) NOT NULL,
  `Libelle` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `Matiere`
--

INSERT INTO `Matiere` (`CodeMat`, `Libelle`) VALUES
('MAT001', 'Mathématiques'),
('MAT002', 'SVT');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `Composer`
--
ALTER TABLE `Composer`
  ADD PRIMARY KEY (`Matricule`,`NumEp`),
  ADD KEY `NumEp` (`NumEp`);

--
-- Index pour la table `Epreuve`
--
ALTER TABLE `Epreuve`
  ADD PRIMARY KEY (`NumEp`),
  ADD KEY `CodeMat` (`CodeMat`);

--
-- Index pour la table `Etudiant`
--
ALTER TABLE `Etudiant`
  ADD PRIMARY KEY (`Matricule`);

--
-- Index pour la table `Matiere`
--
ALTER TABLE `Matiere`
  ADD PRIMARY KEY (`CodeMat`);

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `Composer`
--
ALTER TABLE `Composer`
  ADD CONSTRAINT `composer_ibfk_1` FOREIGN KEY (`Matricule`) REFERENCES `Etudiant` (`Matricule`),
  ADD CONSTRAINT `composer_ibfk_2` FOREIGN KEY (`NumEp`) REFERENCES `Epreuve` (`NumEp`);

--
-- Contraintes pour la table `Epreuve`
--
ALTER TABLE `Epreuve`
  ADD CONSTRAINT `epreuve_ibfk_1` FOREIGN KEY (`CodeMat`) REFERENCES `Matiere` (`CodeMat`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
