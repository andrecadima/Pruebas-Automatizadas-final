Feature: Demoblaze product filtering by category
  As a shopper
  I want to see products by category
  So that I can browse phones, laptops or monitors easily

  Background:
    Given I am on the Demoblaze home page

  @smoke @demoblaze_phones_filter
  Scenario Outline: See phones after selecting the Phones category
    Given the catalog shows "Samsung galaxy s6"
    And the catalog shows "Sony vaio i5"
    When I select the "Phones" category
    Then the catalog displays the "CATEGORIES" heading
    And the catalog shows "<product_name>"
    And "Sony vaio i5" is absent from the catalog

    Examples:
      | product_name     |
      | Nokia lumia 1520 |
      | Nexus 6          |

  @demoblaze_laptops_filter
  Scenario Outline: See laptops after selecting the Laptops category
    Given the catalog shows "Samsung galaxy s6"
    And the catalog shows "Nexus 6"
    When I select the "Laptops" category
    Then the catalog displays the "CATEGORIES" heading
    And the catalog shows "<product_name>"
    And "Nexus 6" is absent from the catalog

    Examples:
      | product_name |
      | Sony vaio i5 |
      | Sony vaio i7 |

  @demoblaze_monitors_filter
  Scenario Outline: See monitors after selecting the Monitors category
    Given the catalog shows "Samsung galaxy s6"
    When I select the "Monitors" category
    Then the catalog displays the "CATEGORIES" heading
    And the catalog shows "<product_name>"
    And "Samsung galaxy s6" is absent from the catalog

    Examples:
      | product_name     |
      | Apple monitor 24 |
      | ASUS Full HD     |
