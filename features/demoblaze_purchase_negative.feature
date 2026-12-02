Feature: Demoblaze required purchase fields
  As a shopper
  I want to know when an order is missing required information
  So that I can correct the order before submitting it

  Background:
    Given I am on the Demoblaze home page
    And I am signed in as a newly registered buyer with username prefix "qa_checkout_"
    And "Samsung galaxy s6" is in my cart

  @negative_purchase_validation
  Scenario Outline: Keep the order form open when <missing_field> is blank
    Given the cart is open with "Samsung galaxy s6" in the product table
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
