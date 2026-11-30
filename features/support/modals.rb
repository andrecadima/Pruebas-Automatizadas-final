module DemoblazeModals
  def find_open_modal(selector)
    modal = find("#{selector}.show")
    Selenium::WebDriver::Wait.new(timeout: Capybara.default_max_wait_time).until do
      page.evaluate_script('arguments[0].getAnimations({subtree: true}).length === 0', modal)
    end
    modal
  end
end

World(DemoblazeModals)
