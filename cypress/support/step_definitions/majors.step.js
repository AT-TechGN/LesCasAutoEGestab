import { Given, When, Then } from "@badeball/cypress-cucumber-preprocessor";

Given("Je suis connecté à la plateforme EGestEtab", () => { 
  cy.login(); 
});

When("J'accède au menu Majors", () => {
  // cliquer sur le menu Organisation puis sur Major pour accéder à la page des majors
  // Ciblage plus robuste : chercher l'ancre contenant le texte, scroller, vérifier visibilité
  cy.contains('a.menu-card-link', 'Organisation')
    .scrollIntoView()
    .should('be.visible')
    .then(($link) => {
      // Si l'élément est recouvert par une couche (animation/overlay), forcer le clic en dernier recours
      cy.wrap($link).click({ force: true });
    });
});

Then("La liste des majors est visible", () => {
    cy.get('.d-flex > :nth-child(16)')
        .scrollIntoView()
        .should('be.visible')
        .then(($link) => {
        // Si l'élément est recouvert par une couche (animation/overlay), forcer le clic en dernier recours
        cy.wrap($link).click({ force: true });
        });
    cy.get('h4')
        .contains("Liste des majors")
        .should("be.visible");
});

Then("Les majors sont affichés correctement", () => {
  cy.get('.page-content > :nth-child(1) > .card > .card-body')
    .should("have.length.greaterThan", 0);
});