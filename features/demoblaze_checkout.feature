Feature: Place an order on DemoBlaze
  As a shopper
  I want to review, submit or cancel an order
  So that I can control what I buy and verify the receipt

  Background:
    Given I am on the Demoblaze home page

  Rule: Shoppers can complete or cancel checkout with products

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
      And I see "Samsung galaxy s6" in my cart with a price of 360
      And the cart shows a total of 360

    @demo @demo_purchase
    Scenario: Purchase Samsung galaxy s6 and Nexus 6 as a guest
      Given the cart is ready for checkout with these products and prices:
        | Product           | Price |
        | Samsung galaxy s6 |   360 |
        | Nexus 6           |   650 |
      And the cart shows 1010 before checkout
      When I open the Place Order form
      And I enter these purchase details:
        | Name        | QA Test Buyer    |
        | Country     | Bolivia          |
        | City        | Cochabamba       |
        | Credit Card | 1234567890123456 |
        | Month       | 12               |
        | Year        | 2026             |
      And I submit the purchase
      Then the order confirmation title is "Thank you for your purchase!"
      And the receipt shows an amount of 1010 USD
      And the receipt shows the customer "QA Test Buyer"
      And the receipt includes a numeric order ID

  Rule: Receipts show the buyer details entered at checkout

    Background:
      Given I am signed in as a newly registered buyer with username prefix "qa_checkout_"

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

  Rule: Checkout handles missing details and an empty cart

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
