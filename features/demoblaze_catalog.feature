Feature: Browse the DemoBlaze product catalog
  As a shopper
  I want to filter and browse products and see their details
  So that I can choose what to buy

  Background:
    Given I am on the Demoblaze home page

  Rule: Category filters show relevant products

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

  Rule: Pagination shows different sets of products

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

  Rule: Product details show what a shopper can buy

    @product_detail_validation
    Scenario Outline: View the exact product title, price and Add to cart link
      When I open the detail page for "<product>"
      Then the product detail title is "<product>"
      And the product detail price is "<price>"
      And the product detail shows the "Add to cart" link

      Examples:
        | product           | price |
        | Samsung galaxy s6 | $360  |
        | Nokia lumia 1520  | $820  |
        | Nexus 6           | $650  |
