Feature: Demoblaze Contact form management and message submission
  As a user or visitor of Demoblaze
  I want to interact with the Contact form modal
  So that I can send feedback, validate field behavior with empty and filled data, and verify modal closure behavior

  Background:
    Given I am on the Demoblaze home page

  @contact_valid_submission
  Scenario: Send contact message successfully with fictitious data
    When I open the contact form
    Then I can see the contact window
    When I fill the contact form with:
      | Email   | qa.tester@test.com        |
      | Name    | QA Tester Camila          |
      | Message | Automated test feedback   |
    And I send the message
    Then I see a confirmation saying "Thanks for the message!!"

  @contact_empty_fields
  Scenario: Send contact message with empty fields
    When I open the contact form
    Then I can see the contact window
    When I send the message without filling any field
    Then I see a confirmation saying "Thanks for the message!!"

  @contact_modal_close_behavior
  Scenario: Verify field persistence and modal state when closing with Close button and X icon
    When I open the contact form
    Then I can see the contact window
    When I write my name as "QA Tester Camila"
    And I close the window
    When I open the contact form again
    Then my name should still be "QA Tester Camila"
    When I write my email as "camila@test.com"
    And I close the window using the X button
    When I open the contact form again
    Then my name should still be "QA Tester Camila"
    And my email should still be "camila@test.com"
    When I write a message saying "Testing field retention upon submission"
    And I send the message
    Then I see a confirmation saying "Thanks for the message!!"
