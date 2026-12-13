# frozen_string_literal: true

require_relative 'base_page'
require_relative 'login_modal'

class HomePage < BasePage
  # =========================================================================
  # SELECTORES CENTRALIZADOS (Barra de navegación y catálogo)
  # =========================================================================
  NAV_BAR         = 'nav.navbar'
  NAV_BRAND       = '#nava'
  NAV_LOGIN_LINK  = '#login2'
  NAV_LOGOUT_LINK = '#logout2'
  NAV_GREETING    = '#nameofuser'
  CATALOG_BODY    = '#tbodyid'
  PRODUCT_CARD    = 'h4.card-title a'

  # =========================================================================
  # NAVEGACIÓN Y SINCRONIZACIÓN
  # =========================================================================
  def open
    visit('/')
    wait_until_visible(NAV_BRAND, text: 'PRODUCT STORE')
    wait_for_page_ready
    self
  end

  def open_login_modal
    find(NAV_LOGIN_LINK, visible: true, wait: DEFAULT_TIMEOUT).click
    modal = LoginModal.new
    modal.modal_container # asegura visibilidad y fin de animaciones
    modal
  end

  def logout
    find(NAV_LOGOUT_LINK, visible: true, wait: DEFAULT_TIMEOUT).click
    wait_until_visible(NAV_LOGIN_LINK)
  end

  # =========================================================================
  # CONSULTAS DE ESTADO Y MATCHERS (Predicate methods)
  # =========================================================================
  def has_user_greeting?(greeting)
    within(NAV_BAR) do
      has_css?(NAV_GREETING, text: greeting, visible: true, wait: DEFAULT_TIMEOUT)
    end
  end

  def logged_in?
    within(NAV_BAR) do
      has_css?(NAV_LOGOUT_LINK, visible: true, wait: DEFAULT_TIMEOUT)
    end
  end

  def select_product(product_name)
    within(CATALOG_BODY) do
      find(PRODUCT_CARD, text: product_name, exact_text: true, wait: DEFAULT_TIMEOUT).click
    end
    wait_for_page_ready
  end
end
