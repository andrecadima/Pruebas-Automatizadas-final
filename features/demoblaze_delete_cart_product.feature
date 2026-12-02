Feature: Demoblaze remove a product from the cart
  As a shopper
  I want to remove a product from my cart
  So that I can correct my order before checkout

  Background:
    Given I am on the Demoblaze home page

  @delete_product_from_cart @PEB-89
  Scenario: Empty the cart by removing its only product
    Given "Samsung galaxy s6" is in my cart
    And the cart is open with "Samsung galaxy s6" in the product table
    When I remove "Samsung galaxy s6" from the cart
    Then the "Products" table in the cart has no product rows
