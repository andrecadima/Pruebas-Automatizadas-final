Given('I browse to Demoblaze page') do
  visit('/')

  expect(page).to have_selector('#nava', wait: 20)

end

When('I click on {string} option') do |option_text|
  click_link(option_text)

  if option_text == "Cart"
    expect(page).to have_selector('h2', text: 'Products', wait: 10)

  elsif option_text == "Contact"
    sleep 1
    expect(page).to have_selector('#exampleModal', wait: 10)

  end
end

When('I enter the registered username in the sign up username field') do
  find(:css, '#sign-username', wait: 10).set(ENV['DEMOBLAZE_USER'])
end

When('I enter the registered password in the sign up password field') do
  find(:css, '#sign-password', wait: 10).set(ENV['DEMOBLAZE_PASSWORD'])
end

# NUEVOS STEPS PARA REGISTRO CON DATOS ALEATORIOS
When('I enter a new random username in the sign up username field') do
  @random_user = "qa_sprint_#{SecureRandom.hex(8)}"
  find(:css, '#sign-username', wait: 10).set(@random_user)

end

When('I enter a new random password in the sign up password field') do
  @random_password = SecureRandom.hex(16)
  find(:css, '#sign-password', wait: 10).set(@random_password)

end

Given('I have a registered Demoblaze test account') do
  test_account
end

When('I enter the registered username in the log in username field') do
  find('#loginusername').set(test_account.first)
end

When('I enter the registered password in the log in password field') do
  find('#loginpassword').set(test_account.last)
end

When('I enter a username without a password') do
  within('#logInModal') do
    find('#loginusername').set('qa_sprint_missing_password')
    expect(page).to have_field('loginpassword', with: '')
  end
end

When('I click on the {string} button in the pop up') do |button_text|
  click_button(button_text, exact: true)
end

When('I accept the alert') do
  page.driver.browser.switch_to.alert.accept

end

Then('the alert message should be {string}') do |expected_message|
  wait = Selenium::WebDriver::Wait.new(timeout: 10)

  alert = wait.until do
    begin
      page.driver.browser.switch_to.alert
    rescue Selenium::WebDriver::Error::NoSuchAlertError
      nil
    end
  end

  actual_message = alert.text


  if actual_message != expected_message
    raise "Alert message is wrong. Expected: #{expected_message} Actual: #{actual_message}"
  end

  alert.accept
end

Then('the welcome message should show the registered username') do
  expect(page).to have_css('#nameofuser', exact_text: "Welcome #{test_account.first}")
end

Given('I am logged in with a registered user') do
  log_in_to_test_account(test_account)
end

Given('I am logged in with a new Demoblaze test account') do
  log_in_to_test_account(register_test_account)
end

# ============ ABOUT US STEPS ============

Then('the about us modal should be displayed') do
  modal = find(:css, '#videoModal', wait: 10)
  expect(modal).to be_visible

end

Then('the about us modal should contain a video preview') do
  within('#videoModal') do
    expect(page).to have_selector('video, iframe, .video-js', wait: 10)

  end
end

Then('the about us modal should contain a message') do
  within('#videoModal') do
    body = find('.modal-body', wait: 10)
    message = body.text.strip
    expect(message.length).to be > 0

  end
end

Then('the about us video source should be loaded') do
  within('#videoModal') do
    video = find('video', wait: 10)
    src = video[:src]

    expect(src).not_to be_nil
    expect(src).not_to eq('')
  end
end

Then('the about us video player should have playback controls') do
  within('#videoModal') do
    expect(page).to have_selector('#example-video', wait: 10)
    expect(page).to have_selector('.vjs-play-control', visible: :all, wait: 10)
    expect(page).to have_selector('.vjs-progress-control', visible: :all, wait: 10)

  end
end

When('I click the "Close" button in the about us modal') do
  modal = find(:css, '#videoModal', visible: true, wait: 10)
  expect(modal).to be_visible
  sleep 2

  within('#videoModal') do
    close_button =
      if has_selector?("button", text: 'Close', wait: 5)
        find('button', text: 'Close', wait: 10)
      else
        find('.modal-footer button.btn-secondary', wait: 10)
      end
    close_button.click
  end

  sleep 2

end

When('I click the "X" button in the about us modal') do
  modal = find(:css, '#videoModal', visible: true, wait: 10)
  expect(modal).to be_visible
  sleep 2

  within('#videoModal') do
    find('.modal-header button.close, button[aria-label="Close"]', wait: 10).click
  end

  sleep 2

end

Then('the about us modal should be closed') do
  expect(page).to have_no_selector('#videoModal.show', wait: 10)

end

When('I play the about us video') do
  within('#videoModal') do
    if has_selector?('.vjs-big-play-button', visible: :all, wait: 5)
      find('.vjs-big-play-button', visible: :all).click
    else
      page.execute_script(
        "document.querySelector('#videoModal video').play();"
      )
    end
  end
  sleep 3

end

Then('the about us video should be playing') do
  initial_time = page.evaluate_script(
    "document.querySelector('#videoModal video').currentTime"
  )

  playing = false

  10.times do
    sleep 1
    current_time = page.evaluate_script(
      "document.querySelector('#videoModal video').currentTime"
    )

    if current_time > initial_time
      puts "***VIDEO ADVANCED FROM #{initial_time} TO #{current_time}"
      playing = true
      break
    end
  end

  expect(playing).to eq(true)

end

# ============ LOGOUT STEPS ============

Then('the welcome message should be visible before logout') do
  expect(page).to have_selector('#nameofuser', visible: true, wait: 10)

end

Then('the Log in option should be visible after logout') do
  expect(page).to have_link('Log in', visible: true, wait: 10)

end

Then('the Sign up option should be visible after logout') do
  expect(page).to have_link('Sign up', visible: true, wait: 10)

end

Then('I should not see a welcome message') do
  expect(page).to have_no_selector('#nameofuser', wait: 10)

end

Given('I start with an empty Demoblaze cart') do
  visit('/cart.html')
  # Demoblaze fills the cart asynchronously, even when the cart is empty.
  wait = Selenium::WebDriver::Wait.new(timeout: Capybara.default_max_wait_time, message: 'The cart did not finish loading')
  wait.until do
    page.evaluate_script(<<~JS)
      window.jQuery && jQuery.active === 0 &&
        performance.getEntriesByType('resource').some(entry => new URL(entry.name).pathname === '/viewcart')
    JS
  end
  expect(page).to have_no_css('#tbodyid tr')
  visit('/')
end

Then('the about us modal should contain a {string} button') do |button_text|
  within('#videoModal') do
    expect(page).to have_selector('.vjs-big-play-button', wait: 10)

  end
end
