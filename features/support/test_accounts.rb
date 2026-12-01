require 'securerandom'

module DemoblazeTestAccounts
  TEST_USERNAME = ENV.fetch('DEMOBLAZE_USER', nil).freeze
  TEST_PASSWORD = ENV.fetch('DEMOBLAZE_PASSWORD', nil).freeze
  TEST_USERNAME_PREFIX = 'qa_tester'.freeze

  def test_account
    @test_account ||= begin
      if TEST_USERNAME.to_s.empty? || TEST_PASSWORD.to_s.empty?
        register_test_account
      else
        [TEST_USERNAME, TEST_PASSWORD]
      end
    end
  end

  def register_test_account
    username = "#{TEST_USERNAME_PREFIX}_#{SecureRandom.hex(8)}"
    password = SecureRandom.hex(16)
    click_link('Sign up')
    within('#signInModal') do
      find('#sign-username').set(username)
      find('#sign-password').set(password)
      accept_alert(/\ASign up successful\.\z/) { click_button('Sign up') }
    end
    expect(page).to have_no_css('#signInModal')
    [username, password]
  end

  def log_in_to_test_account(account)
    username, password = account
    click_link('Log in')
    within('#logInModal') do
      find('#loginusername').set(username)
      find('#loginpassword').set(password)
      click_button('Log in')
    end
    expect(page).to have_css('#nameofuser', exact_text: "Welcome #{username}")
  end
end

World(DemoblazeTestAccounts)
