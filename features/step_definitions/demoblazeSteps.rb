Given('I am on the Demoblaze home page') do
  open_store_home
end

When('I select {string} from the main menu') do |label|
  click_store_menu(label)
end

Then('the browser alert says {string}') do |expected_message|
  accept_alert(/\A#{Regexp.escape(expected_message)}\z/) {}
end

Given('I have opened the Sign up form') do
  click_store_menu('Sign up')
  find_open_modal('#signInModal')
end

When('I enter a new username and a valid password') do
  raise 'The @unique_signup hook did not generate a username' unless @signup_username

  fill_account_form('Sign up', @signup_username, 'QaSignup123!')
end

When('I submit the {string} form') do |form_name|
  submit_account_form(form_name)
end

Then('the {string} dialog is hidden') do |form_name|
  modal, = DemoblazeTestAccounts::FORMS.fetch(form_name)
  page.assert_no_selector(modal)
end

Given('the registered login shopper is available with these default credentials:') do |table|
  @login_account = configured_or_new_login_account(table.rows_hash)
end

Given('I am signed in as the registered login shopper') do
  log_in_to_test_account(@login_account)
end

Given('I am signed in as a newly registered buyer with username prefix {string}') do |prefix|
  log_in_to_test_account(register_test_account(prefix))
end

When('I enter the registered login shopper credentials') do
  fill_account_form('Log in', *@login_account)
end

When('I enter username {string} and password {string} in the Log in form') do |username, password|
  fill_account_form('Log in', username, password)
end

When('I enter username {string} and password {string} to log in') do |username, password|
  @home_page ||= HomePage.new
  @login_modal = @home_page.open_login_modal
  @login_modal.login_as(username, password)
end

Then('the homepage displays the shopper welcome greeting {string}') do |greeting|
  @home_page ||= HomePage.new
  expect(@home_page).to have_user_greeting(greeting)
end

Then('the menu greets the signed-in shopper with {string}') do |greeting|
  within('nav.navbar') do
    page.assert_selector(:xpath, './/a[@id="nameofuser"]', exact_text: "#{greeting} #{@login_account.first}")
  end
end

Then('the main menu shows {string}') do |label|
  within('nav.navbar') { page.assert_selector(:link, label, exact: true) }
end

Then('the main menu no longer shows {string}') do |label|
  within('nav.navbar') { page.assert_no_selector(:link, label, exact: true) }
end

Then("the main menu no longer shows the shopper's welcome message") do
  page.assert_no_selector('nav.navbar #nameofuser')
end

Given('the {string} video dialog is open') do |title|
  click_store_menu(title)
  find_open_modal('#videoModal').find('h5.modal-title', exact_text: title)
end

Then('the {string} video dialog is visible') do |title|
  within('#videoModal.show') do
    page.assert_selector('h5.modal-title', exact_text: title)
    page.assert_selector('#example-video')
  end
end

Then('I see the {string} button on the video preview') do |button_text|
  within('#videoModal #example-video') do
    page.assert_selector("button.vjs-big-play-button[title='#{button_text}']")
  end
end

Then('the video preview loads the {string} stream') do |filename|
  within('#videoModal #example-video') do
    page.assert_selector('video[src]:not([src=""])', visible: :all)
  end
  stream_filename = page.evaluate_script('new URL(window.player.currentSource().src).pathname.split("/").pop()')
  expect(stream_filename).to eq(filename)
end

When('I close the About us dialog with {string}') do |control|
  close_named_modal('#videoModal', control)
end

Then('the {string} video dialog is hidden') do |title|
  page.assert_no_selector('#videoModal h5.modal-title', exact_text: title)
end

When('I play the About us video') do
  within(find_open_modal('#videoModal')) do
    @video_start_time = page.evaluate_script('document.querySelector("#videoModal video").currentTime')
    find('button.vjs-big-play-button').click
  end
end

Then('the video shows a {string} button and a seek bar') do |button_text|
  within('#videoModal #example-video') do
    find('video').hover
    page.assert_selector("button.vjs-play-control[title='#{button_text}']")
    page.assert_selector('.vjs-progress-control')
  end
end

Then('the video plays and its playback time advances') do
  Selenium::WebDriver::Wait.new(timeout: Capybara.default_max_wait_time, message: 'The About us video did not advance').until do
    page.evaluate_script(<<~JS, @video_start_time)
      ((initialTime) => {
        const video = document.querySelector('#videoModal video');
        return !video.paused && video.currentTime > initialTime;
      })(arguments[0])
    JS
  end
end
