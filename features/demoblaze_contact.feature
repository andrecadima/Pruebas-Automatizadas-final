Feature: Demoblaze Contact form
  As a visitor
  I want to send messages through the contact form
  So that I can communicate with the store

  Background:
    Given I am on the Demoblaze home page

  @contact_empty_fields_validation @known_defect
  Scenario: Demoblaze accepts an empty contact message
    Given I open the contact form
    And I can see the contact window
    When I send the message without filling any field
    Then I see a confirmation saying "Thanks for the message!!"

  @smoke @smoke_test_contact_bug_report
  Scenario: Contact form saves information after closing
    Given I open the contact form
    And I can see the contact window
    And I write my name as "QA Contact Tester"
    When I close the window
    And I open the contact form again
    Then my name should still be "QA Contact Tester"
    When I write my email as "qa.contact@example.test"
    And I close the window using the X button
    When I open the contact form again
    Then my name should still be "QA Contact Tester"
    And my email should still be "qa.contact@example.test"
    When I write a message saying "I found a problem"
    And I send the message
    Then I see a confirmation saying "Thanks for the message!!"

  @contact_success
  Scenario: Send message successfully
    Given I open the contact form
    And I can see the contact window
    When I fill the contact form with:
      | Email   | qa.tester@test.com        |
      | Name    | QA Contact Tester         |
      | Message | This is an automated test |
    And I send the message
    Then I see a confirmation saying "Thanks for the message!!"
