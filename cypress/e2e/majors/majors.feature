Feature: Gestion des Majors

  Scenario: Affichage de la liste des majors
    Given Je suis connecté à la plateforme EGestEtab
    When J'accède au menu Majors
    Then La liste des majors est visible
    And Les majors sont affichés correctement