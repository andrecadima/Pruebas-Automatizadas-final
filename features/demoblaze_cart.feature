Feature: Manage my DemoBlaze shopping cart
  As a shopper
  I want to add, remove and keep products in my cart
  So that I can review my selection and its cost before checkout

  Background:
    Given I am on the Demoblaze home page

  Rule: Shoppers can add products to the cart

    @smoke @add_to_cart_single_product
    Scenario Outline: Add a single product to cart
      Given the detail page for "<product>" is open
      When I select "Add to cart" on the product detail
      Then the browser alert says "Product added"

      Examples:
        | product           |
        | Samsung galaxy s6 |
        | Nokia lumia 1520  |
        | Nexus 6           |
        | Iphone 6 32gb      |
        | Sony xperia z5    |
        | HTC One M9        |

    @multiple_products_cart
    Scenario: Show two added products in separate cart rows
      When I add these products to the cart:
        | Product           |
        | Samsung galaxy s6 |
        | Nexus 6           |
      And I select "Cart" from the main menu
      Then the cart lists these products and prices:
        | Product           | Price |
        | Samsung galaxy s6 |   360 |
        | Nexus 6           |   650 |

  Rule: Shoppers can remove a product

    @delete_product_from_cart @PEB-89
    Scenario: Empty the cart by removing its only product
      Given "Samsung galaxy s6" is in my cart
      And the cart is open with "Samsung galaxy s6" in the product table
      When I remove "Samsung galaxy s6" from the cart
      Then the "Products" table in the cart has no product rows

  Rule: The cart total reflects the products it contains

    @smoke @cart_total_validation @PEB-88
    Scenario: Sum the prices of two products
      When I add these products to the cart:
        | Product           |
        | Samsung galaxy s6 |
        | Nexus 6           |
      And I select "Cart" from the main menu
      Then the cart lists these products and prices:
        | Product           | Price |
        | Samsung galaxy s6 |   360 |
        | Nexus 6           |   650 |
      And the cart shows a total of 1010

    @cart_total_after_removal @PEB-89 @demo_extra
    Scenario: Recalculate the total after removing Nexus 6
      Given the cart contains these products:
        | Product           |
        | Samsung galaxy s6 |
        | Nexus 6           |
      And the cart shows 1010 before removal
      When I remove "Nexus 6" from the cart
      Then the cart lists these products and prices:
        | Product           | Price |
        | Samsung galaxy s6 |   360 |
      And the cart shows a total of 360

  @PEB-90
  Rule: The cart keeps products when shoppers navigate or reload

    Background:
      Given "Samsung galaxy s6" is in my cart

    @cart_persistence
    Scenario: Retain a product after returning to the catalog
      When I select "Home" from the main menu
      And I select "Cart" from the main menu
      Then I see "Samsung galaxy s6" in my cart with a price of 360

    @cart_persistence
    Scenario: Retain a product when the cart is reloaded
      Given the cart is open with "Samsung galaxy s6" in the product table
      When I reload the cart
      Then I see "Samsung galaxy s6" in my cart with a price of 360
