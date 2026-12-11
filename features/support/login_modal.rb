# frozen_string_literal: true

require_relative 'base_page'

class LoginModal < BasePage
  MODAL_ID        = '#logInModal'
  USERNAME_INPUT  = '#loginusername'
  PASSWORD_INPUT  = '#loginpassword'
  LOGIN_BUTTON    = 'button[onclick="logIn()"]'
  CLOSE_BUTTON    = '#logInModal .btn-secondary'

  def modal_container
    modal = find("#{MODAL_ID}.show", wait: Capybara.default_max_wait_time)
    wait_for_animations(modal)
    modal
  end

  def visible?
    has_css?("#{MODAL_ID}.show", wait: 5)
  end

  def hidden?
    has_no_css?("#{MODAL_ID}.show", wait: 5)
  end

  def enter_credentials(username, password)
    within(modal_container) do
      find(USERNAME_INPUT).set(username)
      find(PASSWORD_INPUT).set(password)
    end
  end

  def submit
    within(modal_container) do
      find(LOGIN_BUTTON).click
    end
  end

  def login_as(username, password)
    enter_credentials(username, password)
    submit
  end
end
