Feature: Demoblaze About Us modal and promotional video
  As a visitor or customer of Demoblaze
  I want to open the About Us section and interact with its video player and closing controls
  So that I can read company information, watch the promotional video, and close the modal

  Background:
    Given I browse to Demoblaze page

  @about_us_modal_display
  Scenario: Open About Us and verify modal content and playback controls
    When I click on "About us" option
    Then the about us modal should be displayed
    And the about us modal should contain a video preview
    And the about us modal should contain a "Play Video" button
    And the about us video player should have playback controls

  @about_us_video_source
  Scenario: Open About Us and verify the promotional video source is loaded
    When I click on "About us" option
    Then the about us modal should be displayed
    And the about us video source should be loaded

  @about_us_video_playback
  Scenario: Play the About Us video and verify playback advances
    When I click on "About us" option
    And I play the about us video
    Then the about us video should be playing
    And the about us video source should be loaded

  @about_us_close_button
  Scenario: Close the About Us modal using the Close button
    When I click on "About us" option
    And I click the "Close" button in the about us modal
    Then the about us modal should be closed

  @about_us_x_button
  Scenario: Close the About Us modal using the X button
    When I click on "About us" option
    And I click the "X" button in the about us modal
    Then the about us modal should be closed
