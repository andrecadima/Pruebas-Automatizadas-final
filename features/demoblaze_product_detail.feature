Feature: Demoblaze product details
  As a shopper
  I want to view product details
  So that I can check the product name and price before buying

  Background:
    Given I am on the Demoblaze home page

  @product_detail_validation
  Scenario Outline: View the exact product title, price and Add to cart link
    When I open the detail page for "<product>"
    Then the product detail title is "<product>"
    And the product detail price is "<price>"
    And the product detail shows the "Add to cart" link

    Examples:
      | product           | price |
      | Samsung galaxy s6 | $360  |
      | Nokia lumia 1520  | $820  |
      | Nexus 6           | $650  |
