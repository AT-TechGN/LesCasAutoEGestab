Feature: Ajouter un etablissement de transfert

  Scenario: Création d'un nouvel établissement
    Given l'utilisateur est connecté à la plateforme EGestEtab
    And il accède au menu d'etablissement de transfert
    When il clique sur le bouton "Ajouter"
    And il renseigne tous les champs obligatoires
    And il clique sur "Enregistrer"
    Then l'établissement est créé avec succès