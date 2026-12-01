Feature: Demoblaze catalog product pagination
  As a shopper or visitor of Demoblaze
  I want to use the catalog pagination controls Next and Previous
  So that I can move between product pages and compare which products are visible

  Background:
    Given I am on the first page of products

  @pagination_next
  Scenario: Navigate to the next product page using Next
    Given I see these products on the page:
      | Samsung galaxy s6   |
      | Nokia lumia 1520    |
      | Nexus 6             |
      | Samsung galaxy s7   |
      | Iphone 6 32gb       |
      | Sony xperia z5      |
      | HTC One M9          |
      | Sony vaio i5        |
      | Sony vaio i7        |
    When I click the "Next" button
    Then I see these products on the page:
      | Apple monitor 24    |
      | MacBook air         |
      | Dell i7 8gb         |
      | 2017 Dell 15.6 Inch |
      | ASUS Full HD        |
      | MacBook Pro         |

  @pagination_previous
  Scenario: Navigate using Previous in a separate navigation path
    Given I see these products on the page:
      | Samsung galaxy s6   |
      | Nokia lumia 1520    |
      | Nexus 6             |
      | Samsung galaxy s7   |
      | Iphone 6 32gb       |
      | Sony xperia z5      |
      | HTC One M9          |
      | Sony vaio i5        |
      | Sony vaio i7        |
    When I click the "Previous" button
    Then I see these products on the page:
      | Nokia lumia 1520    |
      | Nexus 6             |
      | Samsung galaxy s7   |
      | Iphone 6 32gb       |
      | Sony xperia z5      |
      | HTC One M9          |
      | Sony vaio i5        |
      | Sony vaio i7        |
      | Apple monitor 24    |
