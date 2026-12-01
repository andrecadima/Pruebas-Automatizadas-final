Feature: Demoblaze homepage main carousel navigation
  As a visitor or customer of Demoblaze
  I want to interact with the main homepage carousel using the Next and Previous controls
  So that I can view different promotional banners and verify slide transitions

  Background:
    Given I browse to Demoblaze page

  @carousel_visibility
  Scenario: Verify homepage carousel display and active banner
    Then the carousel should be visible

  @carousel_next_navigation
  Scenario: Navigate to the next carousel slide using Next control
    Then the carousel should be visible
    When I click the next carousel button
    Then the carousel image should change

  @carousel_previous_navigation
  Scenario: Navigate to the previous carousel slide using Previous control
    Then the carousel should be visible
    When I click the previous carousel button
    Then the carousel image should change

  @carousel_full_navigation
  Scenario: Navigate forward and backward through carousel slides
    Then the carousel should be visible
    When I click the next carousel button
    Then the carousel image should change
    When I click the previous carousel button
    Then the carousel image should change
