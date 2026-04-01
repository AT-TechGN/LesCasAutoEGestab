 Cypress.Commands.add('login', (numero = '45866488', password = 'password') => {
    cy.visit('/login');
    cy.get('[name="numero"]').clear().type(numero);
    cy.get('[name="current_password"]').clear().type(password);
    cy.get('button[type="submit"]').click();
});

