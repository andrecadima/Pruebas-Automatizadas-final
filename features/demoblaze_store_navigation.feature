Feature: Navigate the DemoBlaze store
  As a shopper
  I want to open store sections and browse featured images
  So that I can find what I need while shopping

  Background:
    Given I am on the Demoblaze home page

  @main_navigation_validation
  Rule: The main menu opens store sections

    Scenario: Open the product catalog using Home
      Given the detail page for "Samsung galaxy s6" is open
      When I select "Home" from the main menu
      Then the catalog displays the "CATEGORIES" heading
      And the catalog shows "Samsung galaxy s6"

    Scenario: Open the contact form using Contact
      When I select "Contact" from the main menu
      Then the "New message" contact form shows these values:
        | Email   | |
        | Name    | |
        | Message | |

    Scenario: Open the video preview using About us
      When I select "About us" from the main menu
      Then the "About us" video dialog is visible
      And I see the "Play Video" button on the video preview

    Scenario: Open the cart using Cart
      When I select "Cart" from the main menu
      Then the cart displays the "Products" and "Total" headings

    Scenario: Open the sign-in form using Log in
      When I select "Log in" from the main menu
      Then the "Log in" dialog shows the username and password fields

    Scenario: Open the registration form using Sign up
      When I select "Sign up" from the main menu
      Then the "Sign up" dialog shows the username and password fields

  Rule: The store logo returns to the product catalog

    @logo_navigation_from_cart
    Scenario: Open the catalog using the logo from the cart
      Given "Samsung galaxy s6" is in my cart
      And the cart is open with "Samsung galaxy s6" in the product table
      When I select the "PRODUCT STORE" logo
      Then the catalog displays the "CATEGORIES" heading
      And the catalog shows "Samsung galaxy s6"

    @logo_navigation_from_cart
    Scenario: Retain the cart item after using the logo to open the catalog
      Given "Samsung galaxy s6" is in my cart
      And the cart is open with "Samsung galaxy s6" in the product table
      When I select the "PRODUCT STORE" logo
      And I select "Cart" from the main menu
      Then I see "Samsung galaxy s6" in my cart with a price of 360

    @logo_navigation_from_product_detail
    Scenario: Open the catalog using the logo from a product detail
      Given the detail page for "Samsung galaxy s6" is open
      When I select the "PRODUCT STORE" logo
      Then the catalog displays the "CATEGORIES" heading
      And the catalog shows "Samsung galaxy s6"

  Rule: Visitors can browse featured images on the home page

    Background:
      Given I am viewing the "Samsung" image in the featured area

    @carousel_visible
    Scenario: Choose the iPhone image from the featured images
      When I select image 3 using the indicators below the featured images
      Then I see the "iPhone" image in the featured area

    @smoke @carousel_next @demo_extra
    Scenario: See the Nexus image after the Samsung image
      When I click the right arrow beside the featured images
      Then I see the "Nexus" image in the featured area

    @carousel_previous
    Scenario: See the iPhone image when going back from Samsung
      When I click the left arrow beside the featured images
      Then I see the "iPhone" image in the featured area

    @carousel_navigation
    Scenario: Return to the Samsung image after viewing the Nexus image
      When I click the right arrow beside the featured images
      And I click the left arrow once I see the "Nexus" image
      Then I see the "Samsung" image in the featured area
