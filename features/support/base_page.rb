# frozen_string_literal: true

require 'capybara/dsl'
require 'rspec/matchers'

class BasePage
  include Capybara::DSL
  include RSpec::Matchers

  def wait_for_animations(element)
    Selenium::WebDriver::Wait.new(timeout: Capybara.default_max_wait_time).until do
      page.evaluate_script('arguments[0].getAnimations({subtree: true}).length === 0', element)
    end
  end

  def wait_for_page_ready(timeout = Capybara.default_max_wait_time)
    page.document.synchronize(timeout) do
      ready_state = page.evaluate_script('document.readyState')
      raise Capybara::ExpectationNotMet, 'Page load not finished' unless ready_state == 'complete'
    end
  end
end
