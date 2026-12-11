Feature: Manage my DemoBlaze account
  As a shopper
  I want to create an account, log in and log out
  So that I can manage access to my account

  Background:
    Given I am on the Demoblaze home page

  @demoblaze_signup @unique_signup @demo
  Scenario: Create a new shopper account
    Given I have opened the Sign up form
    When I enter a new username and a valid password
    And I submit the "Sign up" form
    Then the browser alert says "Sign up successful."
    And the "Sign up" dialog is hidden

  @smoke @demoblaze_signin
  Scenario: Sign in with the test shopper credentials
    Given the registered login shopper is available with these default credentials:
      | Username prefix | qa_login_   |
      | Password        | QaLogin123! |
    When I select "Log in" from the main menu
    And I enter the registered login shopper credentials
    And I submit the "Log in" form
    Then the menu greets the signed-in shopper with "Welcome"
    And the main menu shows "Log out"

  @logout_validation
  Scenario: Sign out of the test shopper account
    Given the registered login shopper is available with these default credentials:
      | Username prefix | qa_login_   |
      | Password        | QaLogin123! |
    And I am signed in as the registered login shopper
    When I select "Log out" from the main menu
    Then the main menu shows "Log in"
    And the main menu shows "Sign up"
    And the main menu no longer shows the shopper's welcome message
    And the main menu no longer shows "Log out"

  @login_missing_password
  Scenario: Reject a login submission without a password
    When I select "Log in" from the main menu
    And I enter username "qa_sprint_missing_password" and password "" in the Log in form
    And I submit the "Log in" form
    Then the browser alert says "Please fill out Username and Password."
    And the main menu no longer shows the shopper's welcome message

  @pom @smoke
  Scenario: Successful login using Page Object Model
    When I enter username "qa_login_user" and password "QaLogin123!" to log in
    Then the homepage displays the shopper welcome greeting "Welcome"
