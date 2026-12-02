Feature: Demoblaze purchases with different customer details
  As a shopper
  I want the receipt to show the buyer's information
  So that I can verify each purchase

  Background:
    Given I am on the Demoblaze home page
    And I am signed in as a newly registered buyer with username prefix "qa_checkout_"

  @purchase_with_multiple_customer_data @PEB-92
  Scenario Outline: Create a receipt for <name>
    Given "<product>" is in my cart
    And the cart is open with "<product>" in the product table
    And the "Place order" form is open
    When I enter these purchase details:
      | Name        | <name>    |
      | Country     | <country> |
      | City        | <city>    |
      | Credit Card | <card>    |
      | Month       | <month>   |
      | Year        | <year>    |
    And I submit the purchase
    Then the order confirmation title is "Thank you for your purchase!"
    And the receipt shows an amount of <total> USD
    And the receipt shows the customer "<name>"
    And the receipt includes a numeric order ID

    Examples:
      | product           | name           | country | city       | card             | month | year | total |
      | Samsung galaxy s6 | QA Test Buyer  | Bolivia | Cochabamba | 1234567890123456 | 12    | 2026 |   360 |
      | Samsung galaxy s6 | Demo User Test | Bolivia | La Paz     | 9999888877776666 | 01    | 2027 |   360 |
