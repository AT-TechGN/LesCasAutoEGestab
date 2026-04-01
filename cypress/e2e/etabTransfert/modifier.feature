Feature: Modifier un etablissement de transfert

  Scenario: Modification des informations d'un établissement
    Given l'utilisateur est connecté à l'application
    And la liste des majors est affichée
    When il clique sur un major dans la liste
    And il modifie les champs sensibles de l'établissement
    And il enregistre les modifications
    Then les modifications sont enregistrées avec succès
    And les données de l'établissement sont mises à jour