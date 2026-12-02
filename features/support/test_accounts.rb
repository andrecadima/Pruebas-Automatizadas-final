require 'securerandom'

module DemoblazeTestAccounts
  FORMS = {
    'Log in' => ['#logInModal', 'loginusername', 'loginpassword'],
    'Sign up' => ['#signInModal', 'sign-username', 'sign-password']
  }.freeze

  def configured_or_new_login_account(defaults)
    username, password = ENV.values_at('DEMOBLAZE_USER', 'DEMOBLAZE_PASSWORD')
    return [username, password] unless username.to_s.empty? || password.to_s.empty?

    register_test_account(defaults.fetch('Username prefix'), defaults.fetch('Password'))
  end

  def register_test_account(prefix, password = SecureRandom.hex(16))
    username = "#{prefix}#{SecureRandom.hex(8)}"
    click_store_menu('Sign up')
    fill_account_form('Sign up', username, password)
    accept_alert(/\ASign up successful\.\z/) { submit_account_form('Sign up') }
    page.assert_no_selector('#signInModal')
    [username, password]
  end

  def log_in_to_test_account(account)
    username, password = account
    click_store_menu('Log in')
    fill_account_form('Log in', username, password)
    submit_account_form('Log in')
    find('nav.navbar #nameofuser', exact_text: "Welcome #{username}")
  end

  def fill_account_form(form_name, username, password)
    modal, username_field, password_field = FORMS.fetch(form_name)
    within(find_open_modal(modal)) do
      fill_in username_field, with: username
      fill_in password_field, with: password
    end
  end

  def submit_account_form(form_name)
    modal, = FORMS.fetch(form_name)
    within(find_open_modal(modal)) { click_button(form_name, exact: true) }
  end
end

World(DemoblazeTestAccounts)
