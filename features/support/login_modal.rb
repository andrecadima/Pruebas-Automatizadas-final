# frozen_string_literal: true

require_relative 'base_page'

class LoginModal < BasePage
  # =========================================================================
  # SELECTORES CENTRALIZADOS Y CONGELADOS
  # =========================================================================
  MODAL_CONTAINER = '#logInModal'
  MODAL_VISIBLE   = '#logInModal.show'
  USERNAME_FIELD  = '#loginusername'
  PASSWORD_FIELD  = '#loginpassword'
  SUBMIT_BUTTON   = 'button[onclick="logIn()"]'
  CLOSE_BUTTON    = '#logInModal .btn-secondary'
  CLOSE_ICON      = '#logInModal .close'

  # =========================================================================
  # MÉTODOS DE SINCRONIZACIÓN Y ESTADO DEL MODAL
  # =========================================================================
  def modal_container
    modal = wait_until_visible(MODAL_VISIBLE)
    wait_for_animations(modal)
    modal
  end

  def visible?
    has_css?(MODAL_VISIBLE, wait: DEFAULT_TIMEOUT)
  end

  def hidden?
    wait_until_hidden(MODAL_VISIBLE)
  end

  # =========================================================================
  # ACCIONES ENCAPSULADAS CON SELECTORES ESPECÍFICOS
  # =========================================================================
  def enter_credentials(username, password)
    within(modal_container) do
      find(USERNAME_FIELD, visible: true, wait: DEFAULT_TIMEOUT).set(username)
      find(PASSWORD_FIELD, visible: true, wait: DEFAULT_TIMEOUT).set(password)
    end
  end

  def submit
    within(modal_container) do
      find(SUBMIT_BUTTON, visible: true, wait: DEFAULT_TIMEOUT).click
    end
  end

  def close(with: :button)
    within(modal_container) do
      selector = with == :icon ? CLOSE_ICON : CLOSE_BUTTON
      find(selector, visible: true).click
    end
    hidden?
  end

  # Flujo completo de negocio
  def login_as(username, password)
    enter_credentials(username, password)
    submit
  end

  # Intento de login esperando una alerta de error (ej. campos vacíos o credenciales incorrectas)
  def submit_expecting_alert(expected_pattern = nil)
    accept_native_alert(expected_pattern) do
      submit
    end
  end
end
