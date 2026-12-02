Feature: Demoblaze add multiple products to the cart
  As a shopper
  I want to add several products to the cart
  So that I can purchase more than one product

  Background:
    Given I am on the Demoblaze home page

  @multiple_products_cart
  Scenario: Show two added products in separate cart rows
    When I add these products to the cart:
      | Product           |
      | Samsung galaxy s6 |
      | Nexus 6           |
    And I select "Cart" from the main menu
    Then the cart lists these products and prices:
      | Product           | Price |
      | Samsung galaxy s6 |   360 |
      | Nexus 6           |   650 |
