import { Given, When, Then } from "@badeball/cypress-cucumber-preprocessor";

Given("Je suis sur la page de connexion", () => {
  cy.visit("/login");
});

// ======================
// CAS VALIDE
// ======================

When("Je saisis un numéro valide", () => {
  cy.get('[name="numero"]').clear().type("45866488");
});

When("Je saisis un mot de passe valide", () => {
  cy.get('[name="current_password"]').clear().type("password");
});

// ======================
// CAS INVALIDE
// ======================

When("Je saisis un numéro invalide", () => {
  cy.get('[name="numero"]').clear().type("43323432");
});

When("Je saisis un mot de passe invalide", () => {
  cy.get('[name="current_password"]').clear().type("wrongpassword");
});

// ======================
// ACTION COMMUNE
// ======================

When("Je clique sur le bouton connexion", () => {
  cy.get('button[type="submit"]').click();
});

// ======================
// ASSERTIONS
// ======================

Then("Je suis redirigé vers le tableau de bord", () => {
  cy.url().should("include", "/menuPrincipal");
});

Then("Un message d'erreur d'authentification est affiché", () => {
  cy.url().should("include", "/login"); // On reste sur login
  cy.get('.alert').contains('Utilisateur introuvable').should("be.visible");
});