Feature: Consultation des détails d'un major

  Scenario: Afficher les informations d'un major
    Given Je suis connecté à la plateforme
    And Je suis sur la page des majors
    When Je clique sur un major dans la liste
    Then Les détails du major sont affichés
    And Les informations du major sont complètes