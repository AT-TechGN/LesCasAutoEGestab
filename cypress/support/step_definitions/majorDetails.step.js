import { Given, When, Then } from "@badeball/cypress-cucumber-preprocessor";

Given("Je suis connecté à la plateforme", () => {
    cy.login();
    cy.visit("/majors");

});

Given("Je suis sur la page des majors", () => {
    cy.get('h4')
        .contains("Liste des majors")
        .should("be.visible");
});

When("Je clique sur un major dans la liste", () => {
    cy.get('.page-content > :nth-child(1) > .card > .card-body')
    .should("have.length.greaterThan", 0)
    .first()  
    .within(() => { 
        cy.get(':nth-child(1) > :nth-child(5) > .btn-group > .btn-sm.btn-primary')
        .click(); 
    });
    
});

Then("Les détails du major sont affichés", () => {
    cy.get('#majorDetails > #formulaire > :nth-child(3)')
    .contains("Informations générales")
    .should("be.visible");
});

Then("Les informations du major sont complètes", () => {
    cy.get('#formulaire > :nth-child(4)').within(() => {
        cy.contains("Nom").should("exist");
        cy.contains("Acronyme").should("exist");
        cy.contains("Email").should("exist");
    });
});