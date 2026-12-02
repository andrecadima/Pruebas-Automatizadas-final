Feature: Demoblaze cart total validation
  As a shopper
  I want the cart to show the sum of the products I selected
  So that I know how much I will pay

  Background:
    Given I am on the Demoblaze home page

  @smoke @cart_total_validation @PEB-88
  Scenario: Sum the prices of two products
    When I add these products to the cart:
      | Product           |
      | Samsung galaxy s6 |
      | Nexus 6           |
    And I select "Cart" from the main menu
    Then the cart lists these products and prices:
      | Product           | Price |
      | Samsung galaxy s6 |   360 |
      | Nexus 6           |   650 |
    And the cart shows a total of 1010

  @cart_total_after_removal @PEB-89
  Scenario: Recalculate the total after removing Nexus 6
    Given the cart contains these products:
      | Product           |
      | Samsung galaxy s6 |
      | Nexus 6           |
    And the cart shows 1010 before removal
    When I remove "Nexus 6" from the cart
    Then the cart lists these products and prices:
      | Product           | Price |
      | Samsung galaxy s6 |   360 |
    And the cart shows a total of 360
