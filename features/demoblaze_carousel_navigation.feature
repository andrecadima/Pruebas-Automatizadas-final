Feature: Demoblaze homepage main carousel navigation
  As a visitor or customer of Demoblaze
  I want to use the main homepage carousel controls Next and Previous
  So that I can view a different promotional banner in separate navigation paths

  Background:
    Given I browse to Demoblaze page

  @carousel_visibility
  Scenario: Verify the homepage carousel and active banner are visible
    When I view the homepage carousel
    Then the carousel should be visible

  @carousel_next_navigation
  Scenario: Navigate to the next carousel slide using the Next control
    When I click the next carousel button
    Then the carousel image should change

  @carousel_previous_navigation
  Scenario: Navigate to the previous carousel slide using the Previous control
    When I click the previous carousel button
    Then the carousel image should change
