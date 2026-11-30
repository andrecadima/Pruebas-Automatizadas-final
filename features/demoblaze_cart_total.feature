Feature: Demoblaze cart total validation
  As a shopper
  I want to add multiple products to the cart
  So that I can check the total price is calculated correctly

  Background:
    Given I browse to Demoblaze page
    And I start with an empty Demoblaze cart

  @smoke @cart_total_validation @PEB-88
  Scenario: Validate cart total with multiple products
    When I add products with prices to the cart:
      | Product           | Price |
      | Samsung galaxy s6 | 360   |
      | Nexus 6           | 650   |
    And I open the cart page
    Then the cart total should be 1010

  @cart_total_after_removal @PEB-89
  Scenario: Recalculate the cart total after removing a product
    Given I add products with prices to the cart:
      | Product           | Price |
      | Samsung galaxy s6 | 360   |
      | Nexus 6           | 650   |
    And I open the cart page
    And the cart total should be 1010
    When I delete the product "Nexus 6" from the cart
    Then I should not see the product "Nexus 6" in the cart
    And I should see the product "Samsung galaxy s6" in the cart
    And the cart total should be 360
