Feature: Demoblaze add products to cart
  As a guest shopper
  I want to add products to the cart
  So that I can collect items before buying

  Background:
    Given I am on the Demoblaze home page

  @smoke @add_to_cart_single_product
  Scenario Outline: Add a single product to cart
    Given the detail page for "<product>" is open
    When I select "Add to cart" on the product detail
    Then the browser alert says "Product added"

    Examples:
      | product           |
      | Samsung galaxy s6 |
      | Nokia lumia 1520  |
      | Nexus 6           |
      | Iphone 6 32gb      |
      | Sony xperia z5    |
      | HTC One M9        |
