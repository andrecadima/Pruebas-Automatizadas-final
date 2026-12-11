# frozen_string_literal: true

require_relative 'base_page'
require_relative 'login_modal'

class HomePage < BasePage
  NAV_BRAND       = '#nava'
  NAV_LOGIN_LINK  = '#login2'
  NAV_LOGOUT_LINK = '#logout2'
  NAV_GREETING    = '#nameofuser'
  CATALOG_BODY    = '#tbodyid'
  PRODUCT_CARD    = 'h4.card-title a'

  def open
    visit('/')
    find(NAV_BRAND, exact_text: 'PRODUCT STORE', wait: Capybara.default_max_wait_time)
    self
  end

  def open_login_modal
    find(NAV_LOGIN_LINK, visible: true).click
    modal = LoginModal.new
    modal.modal_container
    modal
  end

  def logout
    find(NAV_LOGOUT_LINK, visible: true).click
  end

  def has_user_greeting?(greeting)
    within('nav.navbar') do
      has_css?(NAV_GREETING, text: greeting, visible: true, wait: Capybara.default_max_wait_time)
    end
  end

  def select_product(product_name)
    within(CATALOG_BODY) do
      find(PRODUCT_CARD, text: product_name, exact_text: true, wait: Capybara.default_max_wait_time).click
    end
  end
end
