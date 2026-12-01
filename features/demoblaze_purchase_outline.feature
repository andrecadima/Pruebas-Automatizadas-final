Feature: Demoblaze purchase with different customer data
              As a logged user
              I want to complete purchases with different customer data
  So that I can validate the purchase flow using multiple datasets

        Background:
            Given I browse to Demoblaze page
              And I am logged in with a new Demoblaze test account
              And I start with an empty Demoblaze cart

        @purchase_with_multiple_customer_data @PEB-92
        Scenario Outline: Complete purchase using different customer information
            Given I add "<product_name>" to the cart for purchase outline
              And I open the cart page for purchase outline
              And the cart should display "<product_name>" for purchase outline
              And I click the Place Order button for purchase outline
              And the purchase modal should be visible for purchase outline
             When I complete the purchase outline form with "<name>", "<country>", "<city>", "<card>", "<month>" and "<year>"
              And I confirm the purchase for purchase outline
             Then the purchase outline success message should be "Thank you for your purchase!"
              And the purchase confirmation should show a total of 360 USD
              And the receipt should show the customer "<name>"

        Examples:
                  | product_name      | name            | country | city       | card             | month | year |
                  | Samsung galaxy s6 | QA Test Buyer   | Bolivia | Cochabamba | 1234567890123456 | 12    | 2026 |
                  | Samsung galaxy s6 | Demo User Test  | Bolivia | La Paz     | 9999888877776666 | 01    | 2027 |
