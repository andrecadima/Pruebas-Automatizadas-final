Given('the {string} contact form is open') do |title|
  click_store_menu('Contact')
  find_open_modal('#exampleModal').find('h5.modal-title', exact_text: title)
end

Given('the contact form has these values:') do |table|
  within('#exampleModal.show') do
    table.rows_hash.each { |label, value| find_field(DemoblazeModals::CONTACT_FIELDS.fetch(label), with: value) }
  end
end

Given('I entered these contact details:') do |table|
  fill_contact_form(table.rows_hash)
end

When('I enter these contact details:') do |table|
  fill_contact_form(table.rows_hash)
end

When('I close the contact form with {string}') do |control|
  close_named_modal('#exampleModal', control)
  page.assert_no_selector('#exampleModal')
end

When('I send the contact message') do
  within(find_open_modal('#exampleModal')) { click_button('Send message', exact: true) }
end

Then('the {string} contact form shows these values:') do |title, table|
  within('#exampleModal.show') do
    page.assert_selector('h5.modal-title', exact_text: title)
    table.rows_hash.each do |label, value|
      page.assert_selector(:field, DemoblazeModals::CONTACT_FIELDS.fetch(label), with: value)
    end
  end
end
