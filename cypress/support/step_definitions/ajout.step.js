import { Given, When, Then } from "@badeball/cypress-cucumber-preprocessor";

Given("l'utilisateur est connecté à la plateforme EGestEtab", () => {
    cy.login();
});

Given("il accède au menu d'etablissement de transfert", () => {
    cy.visit("/transfer-estabs");
});

When('il clique sur le bouton "Ajouter"', () => {
    cy.get('.card-header > :nth-child(2) > .btn').click();

});

When("il renseigne tous les champs obligatoires", () => {
    cy.get('.card-header').should("contain", "Ajout établissement transfert");
    cy.get('#formulaire').within(() => {
        cy.get('[name="name"]').type("Etablissement de Transfert Test");
        cy.get('[name="acronym"]').type("ETT");
        cy.get('[name="origin"]').type("Origine Test");
        cy.get('[name="legal_form"]').select("SARL");
        cy.get('[name="numero"]').type("123456789");
        cy.get('[name="phone"]').type("623456789");
        cy.get('[name="email"]').type("test.etab@global-itec.com");
        cy.get('[name="countryId"]').select("GUINEE");
        cy.get('[name="locality_id"]').select("Conakry");
        cy.get('[name="locaity_id"]').select("RATOMA");
        cy.get('[name="address"]').type("Quartier Kipé, Conakry");
        cy.get('[name="latitude"]').type("9.537");
        cy.get('[name="longitude"]').type("-13.678");
        cy.get('[name="observations"]').type("Observations pour l'établissement de transfert de test");
    });
});

When('il clique sur "Enregistrer"', () => {
    cy.get('#formulaire').within(() => {
        cy.get('button[type="submit"]').click();
    });
});

Then("l'établissement est créé avec succès", () => {
    cy.get('.alert-success').contains("Ajout effectué avec succès").should("be.visible");
});
