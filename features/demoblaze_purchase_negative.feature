Feature: Demoblaze required purchase fields and empty cart validations
  As a shopper
  I want to know when an order is missing required information
  So that I can correct the order before submitting it

  Background:
    Given I am on the Demoblaze home page
    And I am signed in as a newly registered buyer with username prefix "qa_checkout_"
    And "Samsung galaxy s6" is in my cart


  @negative_purchase_validation
  Scenario Outline: Keep the order form open when required field <missing_field> is missing
    Given I am signed in as a newly registered buyer with username prefix "qa_checkout_"
    And "Samsung galaxy s6" is in my cart
    And the cart is open with "Samsung galaxy s6" in the product table
    And the "Place order" form is open
    When I enter these purchase details:
      | Name        | <name>            |
      | Country     | Bolivia           |
      | City        | Cochabamba        |
      | Credit Card | <card>            |
      | Month       | 12                |
      | Year        | 2026              |
    And I submit the purchase
    Then the browser alert says "Please fill out Name and Creditcard."
    And the "Place order" form remains open with "<missing_field>" empty
    And the purchase receipt is hidden

    Examples:
      | missing_field | name               | card             |
      | Name          |                    | 1234567890123456 |
      | Credit Card   | QA Negative Tester |                  |
      | Name          |                    |                  |

  @negative_empty_cart_validation
  Scenario: Attempt to place an order with an empty cart and missing required fields
    Given the cart is open with no products
    And the "Place order" form is open
    When I submit the purchase
    Then the browser alert says "Please fill out Name and Creditcard."
    And the "Place order" form remains open with "Name" empty
    And the purchase receipt is hidden

  @negative_empty_cart_validation
  Scenario: Complete purchase attempt with an empty shopping cart and filled details
    Given the cart is open with no products
    And the "Place order" form is open
    When I enter these purchase details:
      | Name        | QA Empty Cart Buyer |
      | Country     | Bolivia             |
      | City        | Cochabamba          |
      | Credit Card | 1234567890123456    |
      | Month       | 12                  |
      | Year        | 2026                |
    And I submit the purchase
    Then the order confirmation title is "Thank you for your purchase!"
    And the receipt shows an amount of 0 USD
    And the receipt shows the customer "QA Empty Cart Buyer"
    And the receipt includes a numeric order ID
