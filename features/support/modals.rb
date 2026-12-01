module DemoblazeModals
  def find_open_modal(selector)
    modal = find("#{selector}.show")
    Selenium::WebDriver::Wait.new(timeout: Capybara.default_max_wait_time).until do
      page.evaluate_script('arguments[0].getAnimations({subtree: true}).length === 0', modal)
    end
    modal
  end

  def assert_contact_form
    within('#exampleModal') do
      find('h5.modal-title').assert_text('New message', exact: true)
      page.assert_selector(:field, 'recipient-email')
      page.assert_selector(:field, 'recipient-name')
      page.assert_selector(:field, 'message-text')
    end
  end
end

World(DemoblazeModals)
