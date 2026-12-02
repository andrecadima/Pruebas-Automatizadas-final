Feature: Demoblaze About Us section
  As a visitor
  I want to see information about the store and play its video
  So that I can learn about Demoblaze

  Background:
    Given I am on the Demoblaze home page

  @smoke @smoke_test_about_us_modal
  Scenario: Open the About us video preview
    When I select "About us" from the main menu
    Then the "About us" video dialog is visible
    And I see the "Play Video" button on the video preview

  @about_us_video_source
  Scenario: Load the video preview
    When I select "About us" from the main menu
    Then the "About us" video dialog is visible
    And the video preview loads the "index.m3u8" stream

  @about_us_video_playback
  Scenario: Use the video playback controls
    Given the "About us" video dialog is open
    When I play the About us video
    Then the video shows a "Pause" button and a seek bar

  @about_us_close_button
  Scenario: Close the About us dialog with the Close button
    Given the "About us" video dialog is open
    When I close the About us dialog with "Close"
    Then the "About us" video dialog is hidden
    And the catalog shows "Samsung galaxy s6"

  @about_us_x_button
  Scenario: Close the About us dialog with the header cross
    Given the "About us" video dialog is open
    When I close the About us dialog with "X"
    Then the "About us" video dialog is hidden
    And the catalog shows "Samsung galaxy s6"

  @about_us_video_play_success
  Scenario: Start playback of the About us video
    Given the "About us" video dialog is open
    When I play the About us video
    Then the video plays and its playback time advances
