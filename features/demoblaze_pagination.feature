Feature: Demoblaze catalog product pagination
  As a shopper or visitor of Demoblaze
  I want to navigate through the product catalog using Next and Previous pagination controls
  So that I can view different pages of items and verify product catalog transitions

  Background:
    Given I am on the Demoblaze home page
    And I am on the first page of products

  @pagination_next
  Scenario: Navigate to the next page of products using Next button
    Then I see these products on the page:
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
  Scenario: Navigate using Previous button from initial page
    Then I see these products on the page:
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
