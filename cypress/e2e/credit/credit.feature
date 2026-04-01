Feature: Validation d'une autorisation de crédit
    @UC-7 @credit @critique
    Scenario: Validation d'une autorisation de crédit valide
        Given Je suis connecté à la plateforme eGestEtab
        And j'accède au menu d'autorisation de crédit
        When je clique sur le bouton "Ajouter"
        And je renseigne tous les champs obligatoires dans le formulaire d'autorisation de crédit
        And je clique sur le bouton "Enregistrer"
        Then un message de confirmation est affiché