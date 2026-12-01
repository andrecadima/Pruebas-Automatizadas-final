Feature: Demoblaze About Us modal and promotional video
  As a visitor or customer of Demoblaze
  I want to access the About Us section and interact with the video player
  So that I can learn about the store and test modal controls (Play, Close, and X)

  Background:
    Given I browse to Demoblaze page

  @about_us_modal_display
  Scenario: Display About Us modal content and video controls
    When I click on "About us" option
    Then the about us modal should be displayed
    And the about us modal should contain a video preview
    And the about us modal should contain a "Play Video" button

  @about_us_video_source
  Scenario: Load promotional video source correctly
    When I click on "About us" option
    Then the about us modal should be displayed
    And the about us video source should be loaded

  @about_us_video_controls
  Scenario: Verify video player playback controls
    When I click on "About us" option
    Then the about us modal should be displayed
    And the about us video player should have playback controls

  @about_us_video_playback
  Scenario: Play the promotional video successfully and verify progress
    When I click on "About us" option
    Then the about us modal should be displayed
    And the about us video source should be loaded
    When I play the about us video
    Then the about us video should be playing

  @about_us_close_button
  Scenario: Close the About Us modal using the Close button
    When I click on "About us" option
    Then the about us modal should be displayed
    When I click the "Close" button in the about us modal
    Then the about us modal should be closed

  @about_us_x_button
  Scenario: Close the About Us modal using the X button
    When I click on "About us" option
    Then the about us modal should be displayed
    When I click the "X" button in the about us modal
    Then the about us modal should be closed
