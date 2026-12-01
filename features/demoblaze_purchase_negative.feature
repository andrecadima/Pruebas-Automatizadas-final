Feature: Demoblaze negative purchase form validations
  As a registered shopper with a valid username and password
  I want to attempt to place orders with missing required information or with an empty cart
  So that I can identify validation issues in the Place Order form

  Background:
    Given I browse to Demoblaze page
    And a username and a password
    And I start with an empty Demoblaze cart

  @negative_purchase_validation
  Scenario Outline: Attempt purchase with a missing required field
    When I add "Samsung galaxy s6" to the cart for negative purchase test
    And I open the cart page for negative purchase test
    And the cart should display "Samsung galaxy s6" for negative purchase test
    And I click the Place Order button for negative purchase test
    And the purchase modal should be visible for negative purchase test
    And I complete the negative purchase form leaving "<missing_field>" empty
    And I confirm the purchase for negative purchase test
    Then the system should handle the missing "<missing_field>" field in the purchase form
    And the "<missing_field>" field should remain empty in the purchase modal
    And no order confirmation should be displayed for the invalid purchase

    Examples:
      | missing_field |
      | Name          |
      | Credit Card   |

  @negative_purchase_empty_cart
  Scenario: Attempt purchase with an empty cart
    When I open the cart page for negative purchase test
    And the cart should be empty for negative purchase test
    And I click the Place Order button for negative purchase test
    And the purchase modal should be visible for negative purchase test
    And I complete the negative purchase form leaving "" empty
    And I confirm the purchase for negative purchase test
    Then the system should handle the purchase attempt with an empty cart
