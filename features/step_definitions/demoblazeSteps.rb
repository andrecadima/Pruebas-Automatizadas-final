Given('I browse to Demoblaze page') do
  open_store_home
end

When('I click on {string} option') do |option_text|
  click_store_menu(option_text)
end

When('I enter a new random username in the sign up username field') do
  within(find_open_modal('#signInModal')) do
    fill_in 'sign-username', with: "qa_sprint_#{SecureRandom.hex(8)}"
  end
end

When('I enter a new random password in the sign up password field') do
  within('#signInModal') { fill_in 'sign-password', with: SecureRandom.hex(16) }
end

Given('I have a registered Demoblaze test account') do
  test_account
end

When('I enter the registered username in the log in username field') do
  within(find_open_modal('#logInModal')) { fill_in 'loginusername', with: test_account.first }
end

When('I enter the registered password in the log in password field') do
  within('#logInModal') { fill_in 'loginpassword', with: test_account.last }
end

When('I enter a username without a password') do
  within(find_open_modal('#logInModal')) do
    fill_in 'loginusername', with: 'qa_sprint_missing_password'
  end
end

When('I click on the {string} button in the pop up') do |button_text|
  within('.modal.show') { click_button(button_text, exact: true) }
end

Then('the alert message should be {string}') do |expected_message|
  accept_alert(/\A#{Regexp.escape(expected_message)}\z/) {}
end

Then('the welcome message should show the registered username') do
  page.assert_selector('#nameofuser', exact_text: "Welcome #{test_account.first}")
end

Given('I am logged in with a registered user') do
  log_in_to_test_account(test_account)
end

Given('I am logged in with a new Demoblaze test account') do
  log_in_to_test_account(register_test_account)
end

Then('the about us modal should be displayed') do
  page.assert_selector('#videoModal.show')
end

Then('the about us modal should contain a video preview') do
  page.assert_selector('#videoModal #example-video')
end

Then('the about us video source should be loaded') do
  within('#videoModal') { page.assert_selector('video[src]:not([src=""])', visible: :all) }
end

Then('the about us video player should have playback controls') do
  within('#videoModal #example-video') do
    page.assert_selector('.vjs-play-control', visible: :all)
    page.assert_selector('.vjs-progress-control', visible: :all)
  end
end

When('I click the "Close" button in the about us modal') do
  within(find_open_modal('#videoModal')) { click_button('Close', exact: true) }
end

When('I click the "X" button in the about us modal') do
  within(find_open_modal('#videoModal')) { find('.modal-header button.close').click }
end

Then('the about us modal should be closed') do
  page.assert_no_selector('#videoModal')
end

# Capture the playback position before clicking Play so the check can detect progress.
When('I play the about us video') do
  within(find_open_modal('#videoModal')) do
    @video_start_time = page.evaluate_script('document.querySelector("#videoModal video").currentTime')
    find('button.vjs-big-play-button').click
  end
end

Then('the about us video should be playing') do
  Selenium::WebDriver::Wait.new(timeout: Capybara.default_max_wait_time, message: 'The About Us video did not advance').until do
    page.evaluate_script(<<~JS, @video_start_time)
      ((initialTime) => {
        const video = document.querySelector('#videoModal video');
        return !video.paused && video.currentTime > initialTime;
      })(arguments[0])
    JS
  end
end

Then('the welcome message should be visible before logout') do
  page.assert_selector('#nameofuser')
end

Then('the Log in option should be visible after logout') do
  within('nav.navbar') { page.assert_selector(:link, 'Log in', exact: true) }
end

Then('the Sign up option should be visible after logout') do
  within('nav.navbar') { page.assert_selector(:link, 'Sign up', exact: true) }
end

Then('I should not see a welcome message') do
  page.assert_no_selector('#nameofuser')
end

Given('I start with an empty Demoblaze cart') do
  start_with_empty_cart
end

Then('the about us modal should contain a {string} button') do |button_text|
  within('#videoModal') do
    page.assert_selector('button.vjs-big-play-button') { |button| button[:title] == button_text }
  end
end
