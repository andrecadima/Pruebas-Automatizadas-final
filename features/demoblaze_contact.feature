Feature: Demoblaze Contact form management and message submission
  As a visitor or customer of Demoblaze
  I want to open the Contact form, submit messages, and close or reopen the modal
  So that I can send feedback and understand whether entered information is preserved

  Background:
    Given I am on the Demoblaze home page

  @contact_modal_display
  Scenario: Open the Contact form and verify all message fields
    When I open the contact form
    Then I can see the contact window
    And the contact modal should contain a "Send message" button
    And the contact modal should contain a "Close" button
    And the contact modal should contain an "X" close button

  @contact_valid_submission
  Scenario: Send a contact message with complete fictitious data
    When I open the contact form
    And I fill the contact form with:
      | Email   | qa.tester@test.com        |
      | Name    | QA Contact Tester         |
      | Message | This is an automated test |
    And I send the message
    Then I see a confirmation saying "Thanks for the message!!"

  @contact_empty_fields_validation
  Scenario: Send a contact message without filling any field
    When I open the contact form
    And I send the message without filling any field
    Then I see a confirmation saying "Thanks for the message!!"

  @contact_close_button_persistence
  Scenario: Preserve entered name after closing with Close and reopening
    When I open the contact form
    And I write my name as "QA Contact Tester"
    And I close the window
    And I open the contact form again
    Then my name should still be "QA Contact Tester"

  @contact_x_button_persistence
  Scenario: Preserve entered name and email after closing with X and reopening
    When I open the contact form
    And I write my name as "QA Contact Tester"
    And I write my email as "qa.contact@example.test"
    And I close the window using the X button
    And I open the contact form again
    Then my name should still be "QA Contact Tester"
    And my email should still be "qa.contact@example.test"
