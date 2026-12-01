Feature: Demoblaze main navigation menu options
  As a shopper or visitor of Demoblaze
  I want to navigate through the main navigation header options
  So that I can access Home, Contact, About us, Cart, Log in, and Sign up pages or modals

  Background:
    Given I am on the Demoblaze home page

  @main_navigation_options
  Scenario Outline: Navigate using main navigation header links
    When I click on "<menu_option>" from the menu
    Then I see the "<menu_option>" section

    Examples:
      | menu_option |
      | Home        |
      | Contact     |
      | About us    |
      | Cart        |
      | Log in      |
      | Sign up     |
