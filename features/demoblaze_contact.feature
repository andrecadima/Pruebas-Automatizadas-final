Feature: Demoblaze Contact form
  As a visitor
  I want to send messages through the contact form
  So that I can communicate with the store

  Background:
    Given I am on the Demoblaze home page
    And the "New message" contact form is open

  @contact_empty_fields_validation @known_defect
  Scenario: Demoblaze confirms an empty contact message
    Given the contact form has these values:
      | Email   | |
      | Name    | |
      | Message | |
    When I send the contact message
    Then the browser alert says "Thanks for the message!!"

  @smoke @smoke_test_contact_bug_report @demo
  Scenario Outline: Keep contact details when reopening the form
    Given I entered these contact details:
      | Email | qa.contact@example.test |
      | Name  | QA Contact Tester       |
    When I close the contact form with "<control>"
    And I select "Contact" from the main menu
    Then the "New message" contact form shows these values:
      | Email | qa.contact@example.test |
      | Name  | QA Contact Tester       |

    Examples:
      | control |
      | Close   |
      | X       |

  @smoke @contact_success
  Scenario: Confirm a completed contact message
    When I enter these contact details:
      | Email   | qa.tester@example.test     |
      | Name    | QA Contact Tester          |
      | Message | This is an automated test  |
    And I send the contact message
    Then the browser alert says "Thanks for the message!!"
