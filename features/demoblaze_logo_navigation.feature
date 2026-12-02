Feature: Demoblaze logo navigation
  As a shopper
  I want the PRODUCT STORE logo to open the catalog
  So that I can continue browsing from other pages

  Background:
    Given I am on the Demoblaze home page

  @logo_navigation_from_cart
  Scenario: Open the catalog using the logo from the cart
    Given "Samsung galaxy s6" is in my cart
    And the cart is open with "Samsung galaxy s6" in the product table
    When I select the "PRODUCT STORE" logo
    Then the catalog displays the "CATEGORIES" heading
    And the catalog shows "Samsung galaxy s6"

  @logo_navigation_from_cart
  Scenario: Retain the cart item after using the logo to open the catalog
    Given "Samsung galaxy s6" is in my cart
    And the cart is open with "Samsung galaxy s6" in the product table
    When I select the "PRODUCT STORE" logo
    And I select "Cart" from the main menu
    Then the cart lists "Samsung galaxy s6" at 360

  @logo_navigation_from_product_detail
  Scenario: Open the catalog using the logo from a product detail
    Given the detail page for "Samsung galaxy s6" is open
    When I select the "PRODUCT STORE" logo
    Then the catalog displays the "CATEGORIES" heading
    And the catalog shows "Samsung galaxy s6"
