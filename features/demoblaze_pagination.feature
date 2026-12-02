Feature: Demoblaze product pagination
  As a shopper
  I want to browse through product pages
  So that I can see all available items

  Background:
    Given I am on the Demoblaze home page

  @smoke @smoke_test_pagination_previous
  Scenario: Show the preceding product set from the first catalog page
    Given the first catalog page lists exactly:
      | Product             |
      | Samsung galaxy s6   |
      | Nokia lumia 1520    |
      | Nexus 6             |
      | Samsung galaxy s7   |
      | Iphone 6 32gb       |
      | Sony xperia z5      |
      | HTC One M9          |
      | Sony vaio i5        |
      | Sony vaio i7        |
    When I select "Previous" in the catalog pagination
    Then the catalog lists exactly:
      | Product             |
      | Samsung galaxy s7   |
      | Nexus 6             |
      | Nokia lumia 1520    |
      | Iphone 6 32gb       |
      | Sony xperia z5      |
      | HTC One M9          |
      | Sony vaio i5        |
      | Sony vaio i7        |
      | Apple monitor 24    |

  @smoke @smoke_test_pagination_next
  Scenario: Show the second product set from the first catalog page
    Given the first catalog page lists exactly:
      | Product             |
      | Samsung galaxy s6   |
      | Nokia lumia 1520    |
      | Nexus 6             |
      | Samsung galaxy s7   |
      | Iphone 6 32gb       |
      | Sony xperia z5      |
      | HTC One M9          |
      | Sony vaio i5        |
      | Sony vaio i7        |
    When I select "Next" in the catalog pagination
    Then the catalog lists exactly:
      | Product             |
      | Apple monitor 24    |
      | MacBook air         |
      | Dell i7 8gb         |
      | 2017 Dell 15.6 Inch |
      | ASUS Full HD        |
      | MacBook Pro         |
