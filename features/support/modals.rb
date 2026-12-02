module DemoblazeModals
  CONTACT_FIELDS = {
    'Email' => 'recipient-email',
    'Name' => 'recipient-name',
    'Message' => 'message-text'
  }.freeze

  def find_open_modal(selector)
    modal = find("#{selector}.show")
    Selenium::WebDriver::Wait.new(timeout: Capybara.default_max_wait_time).until do
      page.evaluate_script('arguments[0].getAnimations({subtree: true}).length === 0', modal)
    end
    modal
  end

  def fill_contact_form(data)
    within(find_open_modal('#exampleModal')) do
      data.each { |label, value| fill_in(CONTACT_FIELDS.fetch(label), with: value) }
    end
  end

  def close_named_modal(selector, control)
    within(find_open_modal(selector)) do
      if control == 'X'
        find('.modal-header button.close[aria-label="Close"]').click
      else
        click_button(control, exact: true)
      end
    end
  end
end

World(DemoblazeModals)
