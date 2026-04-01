# ============================================================
#  RECETTE — eGestEtab
#  Cas Automatisables — Scénarios Gherkin
#  Généré le : 01/04/2026
# ============================================================

Feature: Authentification et gestion des établissements — eGestEtab

  # ──────────────────────────────────────────────
  #  UC-1 : Connexion avec identifiants valides
  # ──────────────────────────────────────────────
  @UC-1 @authentification @smoke
  Scenario: Connexion réussie avec des identifiants valides
    Given l'utilisateur accède à la page de connexion de l'application
    When il saisit un login valide
    And il saisit un mot de passe valide
    And il clique sur le bouton "Connexion"
    Then il est authentifié avec succès
    And il est redirigé vers le tableau de bord

  # ──────────────────────────────────────────────
  #  UC-2 : Refus de connexion avec identifiants invalides
  # ──────────────────────────────────────────────
  @UC-2 @authentification @negatif
  Scenario: Refus de connexion avec des identifiants incorrects
    Given l'utilisateur accède à la page de connexion de l'application
    When il saisit un login invalide
    And il saisit un mot de passe invalide
    And il clique sur le bouton "Connexion"
    Then l'accès est refusé
    And un message d'erreur est affiché à l'utilisateur

  # ──────────────────────────────────────────────
  #  UC-3 : Affichage de la liste des majors
  # ──────────────────────────────────────────────
  @UC-3 @majors @fonctionnel
  Scenario: Affichage de la liste des majors
    Given l'utilisateur est connecté à l'application
    When il accède au menu "Majors"
    Then la liste des majors est affichée correctement

  # ──────────────────────────────────────────────
  #  UC-4 : Consultation du détail d'un major
  # ──────────────────────────────────────────────
  @UC-4 @majors @fonctionnel
  Scenario: Consultation des informations détaillées d'un major
    Given l'utilisateur est connecté à l'application
    And la liste des majors est affichée
    When il clique sur un major dans la liste
    Then les informations complètes du major sont affichées
    And les données affichées sont cohérentes

  # ──────────────────────────────────────────────
  #  UC-5 : Ajout d'un nouvel établissement
  # ──────────────────────────────────────────────
  @UC-5 @etablissements @fonctionnel
  Scenario: Création d'un nouvel établissement
    Given l'utilisateur est connecté à l'application
    And il accède au menu "Établissements"
    When il clique sur le bouton "Ajouter"
    And il renseigne tous les champs obligatoires
    And il clique sur "Enregistrer"
    Then l'établissement est créé avec succès
    And un message de confirmation est affiché

  # ──────────────────────────────────────────────
  #  UC-6 : Modification d'un établissement d'un major
  # ──────────────────────────────────────────────
  @UC-6 @etablissements @fonctionnel
  Scenario: Modification des informations d'un établissement
    Given l'utilisateur est connecté à l'application
    And la liste des majors est affichée
    When il clique sur un major dans la liste
    And il modifie les champs sensibles de l'établissement
    And il enregistre les modifications
    Then les modifications sont enregistrées avec succès
    And les données de l'établissement sont mises à jour

  # ──────────────────────────────────────────────
  #  UC-7 : Validation d'une autorisation de crédit
  # ──────────────────────────────────────────────
  @UC-7 @credit @critique
  Scenario: Validation d'une autorisation de crédit valide
    Given l'utilisateur est connecté à l'application
    And il accède au menu "Autorisation de crédit"
    When il sélectionne un dossier de crédit
    And il valide l'autorisation
    Then le crédit est autorisé
    And le statut du dossier est mis à jour

  # ──────────────────────────────────────────────
  #  UC-24 : Connexion via identifiant unique + mot de passe
  # ──────────────────────────────────────────────
  @UC-24 @authentification @smoke
  Scenario: Connexion réussie via identifiant unique et mot de passe
    Given l'utilisateur est sur la page Login
    When il saisit un identifiant unique valide
    And il saisit le mot de passe valide associé
    And il clique sur le bouton "Se connecter"
    Then il est authentifié avec succès
    And il accède à l'application

  # ──────────────────────────────────────────────
  #  UC-26 : Message d'erreur en cas d'échec de connexion
  # ──────────────────────────────────────────────
  @UC-26 @authentification @negatif
  Scenario: Affichage d'un message d'erreur lors d'un échec de connexion
    Given l'utilisateur est sur la page Login
    When il saisit un identifiant valide
    And il saisit un mot de passe incorrect
    And il clique sur le bouton "Se connecter"
    Then la connexion est refusée
    And un message explicite "Identifiants incorrects" est affiché
    And la page ne se recharge pas sans message d'erreur

  # ──────────────────────────────────────────────
  #  UC-28 : Comportement après plusieurs tentatives ratées
  # ──────────────────────────────────────────────
  @UC-28 @authentification @negatif @robustesse
  Scenario Outline: Stabilité de la page après plusieurs tentatives de connexion échouées
    Given l'utilisateur est sur la page Login
    When il effectue <tentatives> tentatives de connexion avec de faux identifiants
    Then la page reste fonctionnelle et sans plantage
    And les messages d'erreur sont cohérents à chaque tentative
    And aucune redirection inattendue ne se produit

    Examples:
      | tentatives |
      | 3          |
      | 5          |

  # ──────────────────────────────────────────────
  #  UC-29 : Redirection vers le tableau de bord après authentification
  # ──────────────────────────────────────────────
  @UC-29 @authentification @redirection @smoke
  Scenario: Redirection correcte vers le tableau de bord après connexion
    Given l'utilisateur est sur la page Login
    When il se connecte avec un utilisateur valide
    Then il est redirigé vers le tableau de bord attendu
    And aucun bug ou écran blanc n'est affiché
