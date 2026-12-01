Feature: Demoblaze complete purchase flow
  As a shopper
  I want to review my cart and complete or cancel checkout
  So that I can decide which items to buy

        Background:
            Given I browse to Demoblaze page

        @smoke @smoke_test_purchase_complete @PEB-91
        Scenario: Complete a successful purchase order
            Given I am logged in with a new Demoblaze test account
              And I click on the "Samsung galaxy s6" product
              And the product detail page should be displayed for "Samsung galaxy s6"
              And I click on the Add to cart button
              And the alert message should be "Product added."
              And I click on "Cart" option
              And I should see the product "Samsung galaxy s6" in the cart
              And I open the purchase form
              And the place order modal should be displayed
             When I fill in the purchase form with:
                  | Name        | QA Test Buyer       |
                  | Country     | Bolivia             |
                  | City        | Cochabamba          |
                  | Credit Card | 1234 5678 9012 3456 |
                  | Month       | 12                  |
                  | Year        | 2026                |
              And I submit the purchase form
             Then the success message should be "Thank you for your purchase!"
              And the purchase confirmation should show a total of 360 USD
              And the receipt should show the customer "QA Test Buyer"
              And the receipt should include an order number
             When I acknowledge the purchase confirmation
             Then I should remain on the cart page after purchase

        @checkout_cancel
        Scenario: Cancel checkout without losing the cart
            Given I click on the "Samsung galaxy s6" product
              And I click on the Add to cart button
              And the alert message should be "Product added"
              And I click on "Cart" option
              And I open the purchase form
             When I close the purchase form
             Then I should see the product "Samsung galaxy s6" in the cart
              And the cart total should be 360
