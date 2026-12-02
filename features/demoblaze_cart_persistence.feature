@PEB-90
Feature: Demoblaze cart persistence
  As a shopper
  I want the cart to retain my selection
  So that I can continue shopping or reload the cart

  Background:
    Given I am on the Demoblaze home page
    And "Samsung galaxy s6" is in my cart

  @cart_persistence
  Scenario: Retain a product after returning to the catalog
    When I select "Home" from the main menu
    And I select "Cart" from the main menu
    Then the cart lists "Samsung galaxy s6" at 360

  @cart_persistence
  Scenario: Retain a product when the cart is reloaded
    Given the cart is open with "Samsung galaxy s6" in the product table
    When I reload the cart
    Then the cart lists "Samsung galaxy s6" at 360
