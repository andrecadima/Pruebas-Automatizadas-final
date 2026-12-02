Feature: Demoblaze carousel navigation
  As a store visitor
  I want to browse featured images
  So that I can see the home page promotions

  Background:
    Given I am on the Demoblaze home page
    And the carousel is paused on "First slide"

  @carousel_visible
  Scenario: Select the third slide from the carousel indicators
    When I select slide 3 on the carousel
    Then the carousel displays "Third slide"

  @smoke @carousel_next
  Scenario: Advance from the first slide to the second
    When I select "Next" on the carousel
    Then the carousel displays "Second slide"

  @carousel_previous
  Scenario: Go from the first slide back to the third
    When I select "Previous" on the carousel
    Then the carousel displays "Third slide"

  @carousel_navigation
  Scenario: Return to the first slide after advancing
    When I select "Next" on the carousel
    And I go back once "Second slide" is visible on the carousel
    Then the carousel displays "First slide"
