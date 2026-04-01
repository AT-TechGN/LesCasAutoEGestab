Feature: La plateforme EGestEtab doit permettre à un utilisateur autorisé de se connecter

    Scenario: Connexion avec identifiants valides
        Given Je suis sur la page de connexion
        When Je saisis un numéro valide
        And Je saisis un mot de passe valide
        And Je clique sur le bouton connexion
        Then Je suis redirigé vers le tableau de bord

    Scenario: Connexion avec identifiants invalides
        Given Je suis sur la page de connexion
        When Je saisis un numéro invalide
        And Je saisis un mot de passe invalide
        And Je clique sur le bouton connexion
        Then Un message d'erreur d'authentification est affiché