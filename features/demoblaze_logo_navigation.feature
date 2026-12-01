Feature: Demoblaze Product Store logo navigation and cart state persistence
  As a shopper or visitor of Demoblaze
  I want to click on the "Product Store" brand logo from different points in the store
  So that I can return to the Home page from Product Detail and Cart pages while verifying item persistence

  Background:
    Given I browse to Demoblaze page

  @logo_navigation_from_cart
  Scenario: Click on Product Store logo returns to Home page from Cart and maintains cart state
    When I add the product "Samsung galaxy s6" to the cart
    And I click on "Cart" option
    Then I should be on the cart page
    When I click on the logo
    Then I should be redirected to the home page
    And the cart should still contain the added items

  @logo_navigation_from_product_detail
  Scenario: Click on Product Store logo returns to Home page from Product Detail page
    When I click on the "Samsung galaxy s6" product
    Then I should be on the product detail page for "Samsung galaxy s6"
    When I click on the logo
    Then I should be redirected to the home page
    And the product detail page should be closed
