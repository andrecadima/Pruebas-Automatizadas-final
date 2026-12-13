# frozen_string_literal: true

require 'capybara/dsl'
require 'rspec/matchers'

class BasePage
  include Capybara::DSL
  include RSpec::Matchers

  # Timeout por defecto para sincronizaciones explícitas
  DEFAULT_TIMEOUT = Capybara.default_max_wait_time

  # =========================================================================
  # GESTIÓN DE ESPERAS Y SINCRONIZACIÓN (Sin sleep)
  # =========================================================================

  # Espera a que finalicen las transiciones/animaciones CSS (ej. fade de Bootstrap en modales)
  def wait_for_animations(element, timeout = DEFAULT_TIMEOUT)
    Selenium::WebDriver::Wait.new(timeout: timeout).until do
      page.evaluate_script('arguments[0].getAnimations({subtree: true}).length === 0', element)
    end
  end

  # Espera a que el DOM y scripts de la página terminen de cargar completamente
  def wait_for_page_ready(timeout = DEFAULT_TIMEOUT)
    page.document.synchronize(timeout) do
      ready_state = page.evaluate_script('document.readyState')
      raise Capybara::ExpectationNotMet, 'Page load not finished' unless ready_state == 'complete'
    end
  end

  # Espera activa y segura a que un selector CSS/XPath esté presente y visible
  def wait_until_visible(selector, timeout = DEFAULT_TIMEOUT, **options)
    find(selector, visible: true, wait: timeout, **options)
  end

  # Espera activa hasta que un elemento deje de estar visible (espera negativa)
  def wait_until_hidden(selector, timeout = DEFAULT_TIMEOUT)
    has_no_css?(selector, visible: true, wait: timeout)
  end

  # Manejo robusto de alertas nativas del navegador con espera explícita
  def accept_native_alert(expected_pattern = nil, timeout = DEFAULT_TIMEOUT, &trigger_action)
    if expected_pattern
      accept_alert(expected_pattern, wait: timeout, &trigger_action)
    else
      accept_alert(wait: timeout, &trigger_action)
    end
  end
end
