# 🏦 eGestEtab — Automatisation des Tests QA

> Plateforme de gestion des établissements de transfert d'argent  
> Documentation des cas de test automatisables · Recette fonctionnelle

---

## 📋 Table des matières

- [Présentation du projet](#-présentation-du-projet)
- [Architecture des tests](#-architecture-des-tests)
- [Prérequis](#-prérequis)
- [Installation](#-installation)
- [Structure des fichiers](#-structure-des-fichiers)
- [Cas de test automatisables](#-cas-de-test-automatisables)
  - [Module Authentification](#-module-authentification)
  - [Module Majors](#-module-majors)
  - [Module Établissements](#-module-établissements)
  - [Module Autorisation de Crédit](#-module-autorisation-de-crédit)
- [Exécution des tests](#-exécution-des-tests)
- [Tags disponibles](#-tags-disponibles)
- [Résultats & Reporting](#-résultats--reporting)
- [Conventions de nommage](#-conventions-de-nommage)
- [Contacts & Contribution](#-contacts--contribution)

---

## 🎯 Présentation du projet

**eGestEtab** est une plateforme web dédiée à la gestion des établissements de transfert d'argent. Elle permet de gérer les accès utilisateurs, les établissements (majors), et les autorisations de crédit.

Ce dépôt centralise les **cas de test automatisables** issus de la phase de recette fonctionnelle, rédigés en **Gherkin (BDD)** et exécutables via **Cypress**.

| Informations          | Détails                          |
|-----------------------|----------------------------------|
| Projet                | eGestEtab                        |
| Type                  | Plateforme de transfert d'argent |
| Méthode de test       | BDD — Gherkin / Cypress          |
| Nombre de cas totaux  | 29 cas automatisables            |
| Cas documentés        | 11 cas (v1.0)                    |
| Auteur                | Équipe QA — alcen                |
| Dernière mise à jour  | Avril 2026                       |

---

## 🏗 Architecture des tests

```
egestEtab-tests/
├── cypress/
│   ├── e2e/
│   │   ├── authentification/
│   │   │   ├── UC-1_connexion_valide.cy.js
│   │   │   ├── UC-2_connexion_invalide.cy.js
│   │   │   ├── UC-24_identifiant_unique.cy.js
│   │   │   ├── UC-26_message_erreur.cy.js
│   │   │   ├── UC-28_tentatives_multiples.cy.js
│   │   │   └── UC-29_redirection_dashboard.cy.js
│   │   ├── majors/
│   │   │   ├── UC-3_liste_majors.cy.js
│   │   │   └── UC-4_detail_major.cy.js
│   │   ├── etablissements/
│   │   │   ├── UC-5_ajout_etablissement.cy.js
│   │   │   └── UC-6_modification_etablissement.cy.js
│   │   └── credit/
│   │       └── UC-7_autorisation_credit.cy.js
│   ├── fixtures/
│   │   ├── users.json
│   │   ├── majors.json
│   │   └── etablissements.json
│   ├── support/
│   │   ├── commands.js
│   │   └── e2e.js
│   └── features/
│       └── cas_automatisables_eGestEtab.feature
├── cypress.config.js
├── package.json
└── README.md
```

---

## ✅ Prérequis

Avant d'exécuter les tests, assurez-vous d'avoir les éléments suivants installés :

- **Node.js** ≥ 18.x
- **npm** ≥ 9.x ou **yarn** ≥ 1.22
- **Cypress** ≥ 13.x
- Accès à l'environnement de recette **eGestEtab**
- Un compte utilisateur de test valide (voir UC-7/UC-8 pour la création)

---

## ⚙️ Installation

```bash
# 1. Cloner le dépôt
git clone https://github.com/votre-org/egestEtab-tests.git
cd egestEtab-tests

# 2. Installer les dépendances
npm install

# 3. Configurer les variables d'environnement
cp cypress.env.example.json cypress.env.json
# → Renseigner BASE_URL, USER_LOGIN, USER_PASSWORD
```

**Exemple de `cypress.env.json` :**

```json
{
  "BASE_URL": "https://recette.egestEtab.example.com",
  "USER_LOGIN": "testuser@egestEtab.com",
  "USER_PASSWORD": "MotDePasseTest123!"
}
```

---

## 📁 Structure des fichiers

| Fichier / Dossier                        | Rôle                                         |
|------------------------------------------|----------------------------------------------|
| `cypress/e2e/`                           | Scénarios de test organisés par module       |
| `cypress/features/*.feature`             | Scénarios Gherkin (source BDD)               |
| `cypress/fixtures/`                      | Données de test (JSON)                       |
| `cypress/support/commands.js`            | Commandes personnalisées Cypress             |
| `cypress.config.js`                      | Configuration globale Cypress                |

---

## 🧪 Cas de test automatisables

### 🔐 Module Authentification

---

#### UC-1 — Connexion avec identifiants valides
> **Tags :** `@smoke` `@authentification`  
> **Priorité :** Haute

**Exigence :** La plateforme eGestEtab doit permettre à un utilisateur autorisé de se connecter.

**Étapes :**
1. Accéder à la page de connexion de l'application
2. Saisir un login valide
3. Saisir un mot de passe valide
4. Cliquer sur le bouton **Connexion**

**Résultat attendu :** L'utilisateur est authentifié et redirigé vers le tableau de bord.

---

#### UC-2 — Refus de connexion avec identifiants incorrects
> **Tags :** `@negatif` `@authentification`  
> **Priorité :** Haute

**Exigence :** La plateforme eGestEtab doit bloquer l'accès avec des identifiants incorrects.

**Étapes :**
1. Accéder à la page de connexion
2. Saisir un login invalide
3. Saisir un mot de passe invalide
4. Cliquer sur le bouton **Connexion**

**Résultat attendu :** L'accès est refusé. Un message d'erreur est affiché.

> ⚠️ **Remarque :** Cas négatif — vérifier que le message est explicite et non générique.

---

#### UC-24 — Connexion via numéro identifiant unique
> **Tags :** `@smoke` `@authentification`  
> **Priorité :** Haute  
> **Réf. :** EG-1 — Page Login

**Exigence :** Permettre la connexion via numéro identifiant unique + mot de passe.

**Étapes :**
1. Accéder à la page Login
2. Saisir un identifiant unique valide
3. Saisir le mot de passe valide associé
4. Cliquer sur **Se connecter**

**Résultat attendu :** L'utilisateur est authentifié avec succès et accède à l'application.

> 💡 **Remarque :** Utiliser un utilisateur créé dans les UC-07/08.

---

#### UC-26 — Message d'erreur en cas d'échec de connexion
> **Tags :** `@negatif` `@authentification`  
> **Priorité :** Moyenne  
> **Réf. :** EG-28 — Problème de connexion

**Exigence :** Afficher un message d'erreur explicite en cas d'échec de connexion.

**Étapes :**
1. Accéder à la page Login
2. Saisir un identifiant valide avec un mauvais mot de passe
3. Cliquer sur **Se connecter**

**Résultat attendu :** La connexion est refusée. Le message *« Identifiants incorrects »* est affiché.

> ⚠️ **Remarque :** Vérifier que la page ne se recharge pas silencieusement sans message (comportement initial signalé).

---

#### UC-28 — Stabilité après plusieurs tentatives de connexion échouées
> **Tags :** `@negatif` `@authentification` `@robustesse`  
> **Priorité :** Moyenne  
> **Réf. :** EG-28 — Problème de connexion

**Exigence :** Aucun bug d'UI (boucle, crash) lors de multiples erreurs de login.

**Étapes :**
1. Effectuer 3 à 5 tentatives de connexion avec de faux identifiants
2. Observer l'affichage de la page et les messages à chaque tentative

**Résultat attendu :**
- La page reste fonctionnelle et sans plantage
- Les messages d'erreur restent cohérents à chaque tentative
- Aucune redirection inattendue ne se produit

> 💡 **Remarque :** Vérifier s'il existe un mécanisme de verrouillage de compte (si prévu).

---

#### UC-29 — Redirection vers le tableau de bord après authentification
> **Tags :** `@smoke` `@authentification` `@redirection`  
> **Priorité :** Haute  
> **Réf. :** EG-29 — Erreur de redirection après authentification

**Exigence :** Après authentification, l'utilisateur doit être redirigé vers le tableau de bord.

**Étapes :**
1. Accéder à la page Login
2. Se connecter avec un utilisateur valide
3. Observer la page affichée après connexion

**Résultat attendu :** La page cible est le tableau de bord. Aucun écran blanc ni erreur.

> 💡 **Remarque :** Se base sur un utilisateur valide issu de UC-14.

---

### 👥 Module Majors

---

#### UC-3 — Affichage de la liste des majors
> **Tags :** `@fonctionnel` `@majors`  
> **Priorité :** Haute

**Exigence :** La plateforme eGestEtab doit afficher la liste des majors.

**Étapes :**
1. Se connecter à l'application
2. Accéder au menu **Majors**

**Résultat attendu :** La liste des majors est affichée correctement.

---

#### UC-4 — Consultation du détail d'un major
> **Tags :** `@fonctionnel` `@majors`  
> **Priorité :** Moyenne

**Exigence :** La plateforme eGestEtab doit afficher le détail d'un major.

**Étapes :**
1. Se connecter à l'application
2. Accéder à la liste des majors
3. Cliquer sur un major dans la liste

**Résultat attendu :** Les informations complètes du major sont affichées. Les données sont cohérentes.

> 💡 **Remarque :** Vérifier la cohérence des données affichées.

---

### 🏢 Module Établissements

---

#### UC-5 — Ajout d'un nouvel établissement
> **Tags :** `@fonctionnel` `@etablissements`  
> **Priorité :** Haute

**Exigence :** La plateforme eGestEtab doit permettre l'ajout d'un établissement.

**Étapes :**
1. Accéder au menu **Établissements**
2. Cliquer sur **Ajouter**
3. Renseigner tous les champs obligatoires
4. Cliquer sur **Enregistrer**

**Résultat attendu :** L'établissement est créé. Un message de succès est affiché.

> ⚠️ **Remarque :** Vérifier la validation des données obligatoires.

---

#### UC-6 — Modification d'un établissement d'un major
> **Tags :** `@fonctionnel` `@etablissements`  
> **Priorité :** Moyenne

**Exigence :** La plateforme eGestEtab doit permettre la modification d'un établissement d'un major.

**Étapes :**
1. Se connecter à l'application
2. Accéder à la liste des majors
3. Cliquer sur un major dans la liste
4. Modifier les informations de l'établissement
5. Enregistrer les modifications

**Résultat attendu :** Les modifications sont enregistrées. Les données sont mises à jour.

> ⚠️ **Remarque :** Tester les champs sensibles (ex. IBAN, numéro d'agrément).

---

### 💳 Module Autorisation de Crédit

---

#### UC-7 — Validation d'une autorisation de crédit valide
> **Tags :** `@critique` `@credit`  
> **Priorité :** Haute

**Exigence :** La plateforme eGestEtab doit autoriser un crédit valide.

**Étapes :**
1. Accéder au menu **Autorisation de crédit**
2. Sélectionner un dossier de crédit
3. Valider l'autorisation

**Résultat attendu :** Le crédit est autorisé. Le statut du dossier est mis à jour.

> 🔴 **Remarque :** Action critique — s'assurer d'utiliser des données de recette uniquement.

---

## ▶️ Exécution des tests

```bash
# Ouvrir Cypress en mode interactif
npx cypress open

# Exécuter tous les tests en mode headless
npx cypress run

# Exécuter un module spécifique
npx cypress run --spec "cypress/e2e/authentification/**"

# Exécuter par tag (avec cypress-grep)
npx cypress run --env grepTags="@smoke"
npx cypress run --env grepTags="@negatif"
npx cypress run --env grepTags="@critique"
```

---

## 🏷 Tags disponibles

| Tag               | Description                                          |
|-------------------|------------------------------------------------------|
| `@smoke`          | Tests critiques — à exécuter en priorité absolue     |
| `@fonctionnel`    | Tests fonctionnels nominaux                          |
| `@negatif`        | Cas d'erreur et comportements négatifs               |
| `@critique`       | Actions sensibles à haut impact métier               |
| `@robustesse`     | Tests de stabilité et résistance de l'interface      |
| `@redirection`    | Vérification des flux de navigation                  |
| `@authentification` | Module login / session utilisateur                 |
| `@majors`         | Module gestion des majors                            |
| `@etablissements` | Module gestion des établissements                    |
| `@credit`         | Module autorisations de crédit                       |

---

## 📊 Résultats & Reporting

Les rapports sont générés automatiquement après chaque exécution dans le dossier `cypress/reports/`.

```bash
# Générer un rapport HTML (avec mochawesome)
npx cypress run --reporter mochawesome
```

| Statut        | Description                      |
|---------------|----------------------------------|
| ✅ Passed     | Test réussi                      |
| ❌ Failed     | Test échoué — à investiguer      |
| ⏭ Skipped    | Test ignoré (données manquantes) |
| 🔄 À renseigner | Résultat non encore exécuté   |

---

## 📐 Conventions de nommage

- **IDs des cas :** `UC-{numéro}` (ex. UC-1, UC-24)
- **Fichiers Cypress :** `UC-{numéro}_{description_courte}.cy.js`
- **Tags Gherkin :** `@{module}` + `@{type}` (ex. `@authentification @smoke`)
- **Fixtures :** `{module}.json` en camelCase

---

## 👤 Contacts & Contribution

| Rôle             | Nom       |
|------------------|-----------|
| QA Lead          | alcen     |
| Outil            | Cypress   |
| Méthode          | BDD / Gherkin |

Pour contribuer, créer une branche `feat/UC-{numéro}` et soumettre une Pull Request avec les cas Gherkin et le fichier `.cy.js` correspondant.

---

*Documentation générée dans le cadre de la recette fonctionnelle eGestEtab · Avril 2026*