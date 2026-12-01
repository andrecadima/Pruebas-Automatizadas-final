Feature: Demoblaze Product Store logo navigation and cart state persistence
  As a shopper or visitor of Demoblaze
  I want to click the "Product Store" brand logo from Product Detail and Cart pages
  So that I can return to Home without losing products added to my cart

  Background:
    Given I browse to Demoblaze page

  @logo_navigation_from_cart
  Scenario: Return Home with Product Store logo from Cart and keep added products
    When I add the product "Samsung galaxy s6" to the cart
    And I click on "Cart" option
    And I should be on the cart page
    And I click on the logo
    Then I should be redirected to the home page
    And the cart should still contain the added items

  @logo_navigation_from_product_detail
  Scenario: Return Home with Product Store logo from Product Detail
    When I click on the "Samsung galaxy s6" product
    And I should be on the product detail page for "Samsung galaxy s6"
    And I click on the logo
    Then I should be redirected to the home page
    And the product detail page should be closed
