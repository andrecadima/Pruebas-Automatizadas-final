require 'securerandom'

module DemoblazeTestAccounts
  def test_account
    @test_account ||= begin
      username = ENV['DEMOBLAZE_USER']
      password = ENV['DEMOBLAZE_PASSWORD']
      if username.to_s.empty? || password.to_s.empty?
        register_test_account
      else
        [username, password]
      end
    end
  end

  def register_test_account
    username = "qa_sprint_#{SecureRandom.hex(8)}"
    password = SecureRandom.hex(16)
    click_link('Sign up')
    expect(page).to have_css('#signInModal', visible: true, wait: 10)
    within('#signInModal') do
      find('#sign-username', wait: 10).set(username)
      find('#sign-password', wait: 10).set(password)
      accept_alert(/\ASign up successful\.\z/) { click_button('Sign up') }
    end
    expect(page).to have_no_css('#signInModal', wait: 10)
    [username, password]
  end

  def log_in_to_test_account(account)
    username, password = account
    click_link('Log in')
    expect(page).to have_css('#logInModal', visible: true, wait: 10)
    within('#logInModal') do
      find('#loginusername', wait: 10).set(username)
      find('#loginpassword', wait: 10).set(password)
      click_button('Log in')
    end
    expect(page).to have_css('#nameofuser', exact_text: "Welcome #{username}", wait: 10)
  end
end

World(DemoblazeTestAccounts)
