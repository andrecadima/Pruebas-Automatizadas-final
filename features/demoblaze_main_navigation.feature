@main_navigation_validation
Feature: Demoblaze main menu options
  As a shopper
  I want to open the store's main sections
  So that I can find the catalog, cart and account forms

  Background:
    Given I am on the Demoblaze home page

  Scenario: Open the product catalog using Home
    Given the detail page for "Samsung galaxy s6" is open
    When I select "Home" from the main menu
    Then the catalog displays the "CATEGORIES" heading
    And the catalog shows "Samsung galaxy s6"

  Scenario: Open the contact form using Contact
    When I select "Contact" from the main menu
    Then the "New message" contact form shows these values:
      | Email   | |
      | Name    | |
      | Message | |

  Scenario: Open the video preview using About us
    When I select "About us" from the main menu
    Then the "About us" video dialog is visible
    And I see the "Play Video" button on the video preview

  Scenario: Open the cart using Cart
    When I select "Cart" from the main menu
    Then the cart displays the "Products" and "Total" headings

  Scenario: Open the sign-in form using Log in
    When I select "Log in" from the main menu
    Then the "Log in" dialog shows the username and password fields

  Scenario: Open the registration form using Sign up
    When I select "Sign up" from the main menu
    Then the "Sign up" dialog shows the username and password fields
