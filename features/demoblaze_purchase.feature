Feature: Demoblaze complete purchase flow
  As a shopper
  I want to complete or cancel checkout
  So that I can manage my order

  Background:
    Given I am on the Demoblaze home page

  @smoke @smoke_test_purchase_complete @PEB-91
  Scenario: Confirm an order for Samsung galaxy s6
    Given I am signed in as a newly registered buyer with username prefix "qa_checkout_"
    And "Samsung galaxy s6" is in my cart
    And the cart is open with "Samsung galaxy s6" in the product table
    When I open the Place Order form
    And I enter these purchase details:
      | Name        | QA Test Buyer       |
      | Country     | Bolivia             |
      | City        | Cochabamba          |
      | Credit Card | 1234 5678 9012 3456 |
      | Month       | 12                  |
      | Year        | 2026                |
    And I submit the purchase
    Then the order confirmation title is "Thank you for your purchase!"
    And the receipt shows an amount of 360 USD
    And the receipt shows the customer "QA Test Buyer"
    And the receipt includes a numeric order ID

  @smoke @checkout_acknowledge @PEB-91
  Scenario: Close a successful purchase receipt using OK
    Given I am signed in as a newly registered buyer with username prefix "qa_checkout_"
    And "Samsung galaxy s6" is in my cart
    And the cart is open with "Samsung galaxy s6" in the product table
    And a purchase receipt is displayed for an order with these details:
      | Name        | QA Test Buyer       |
      | Country     | Bolivia             |
      | City        | Cochabamba          |
      | Credit Card | 1234 5678 9012 3456 |
      | Month       | 12                  |
      | Year        | 2026                |
    When I select "OK" on the purchase receipt
    Then the purchase receipt is hidden
    And the cart displays the "Products" and "Total" headings

  @checkout_cancel
  Scenario: Close the Place order form without losing the cart item
    Given "Samsung galaxy s6" is in my cart
    And the cart is open with "Samsung galaxy s6" in the product table
    And the "Place order" form is open
    When I close the Place order form
    Then the "Place order" form is hidden
    And the cart lists "Samsung galaxy s6" at 360
    And the cart shows a total of 360
