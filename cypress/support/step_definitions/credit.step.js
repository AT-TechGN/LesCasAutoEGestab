import { Given, When, Then } from "@badeball/cypress-cucumber-preprocessor";

Given("Je suis connecté à la plateforme", () => {
    cy.login();
});

Given("j'accède au menu d'autorisation de crédit", () => {
    cy.visit("/credit-authorizations");

});

When('je clique sur le bouton "Ajouter"', () => {
    cy.get('.card-header > .btn').click();

});

When("je renseigne tous les champs obligatoires dans le formulaire d'autorisation de crédit", () => {
    cy.get('#formulaire').within(() => {
        cy.get('[name="beneficiary_id"]').select("4");
        cy.get('[name="ceiling_amount"]').type("20000000");
        cy.get('[name="currency_id"]').select("Francs guinÔö£┬«en");
        cy.get('[name="started_at"]').type("2024-01-01");
        cy.get('[name="ended_at"]').type("2024-12-31");
        cy.get('.text-center > #btnnSubmit').click();
    });
});

When('je clique sur le bouton"Enregistrer"', () => {
    cy.get('#formulaire').within(() => {
        cy.get('button[type="submit"]').click();
    });
});


Then("un message de confirmation est affiché", () => {
    cy.contains("Crédit ajouté avec succès").should("be.visible");
});