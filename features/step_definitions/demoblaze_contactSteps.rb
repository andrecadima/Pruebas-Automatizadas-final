Given('I am on the Demoblaze home page') do
  open_store_home
end

When(/^I open the contact form(?: again)?$/) do
  click_store_menu('Contact')
end

Then('I can see the contact window') do
  assert_contact_form
end

Then('the contact modal should contain a {string} button') do |button_text|
  within('#exampleModal') { page.assert_selector(:button, button_text, exact: true) }
end

Then('the contact modal should contain an "X" close button') do
  within('#exampleModal') { page.assert_selector('.modal-header button.close') }
end

When(/^I send the message(?: without filling any field)?$/) do
  within(find_open_modal('#exampleModal')) { click_button('Send message', exact: true) }
end

When('I write my name as {string}') do |name|
  within(find_open_modal('#exampleModal')) { fill_in 'recipient-name', with: name }
end

Then('my name should still be {string}') do |expected_name|
  within('#exampleModal') { page.assert_selector(:field, 'recipient-name', with: expected_name) }
end

When('I write my email as {string}') do |email|
  within(find_open_modal('#exampleModal')) { fill_in 'recipient-email', with: email }
end

When(/^I close the window(?: using the (X) button)?$/) do |close_icon|
  within(find_open_modal('#exampleModal')) do
    if close_icon
      find('.modal-header button.close').click
    else
      click_button('Close', exact: true)
    end
  end
  page.assert_no_selector('#exampleModal')
end

Then('my email should still be {string}') do |expected_email|
  within('#exampleModal') { page.assert_selector(:field, 'recipient-email', with: expected_email) }
end

When('I write a message saying {string}') do |message|
  within(find_open_modal('#exampleModal')) { fill_in 'message-text', with: message }
end

Then('I see a confirmation saying {string}') do |expected_message|
  accept_alert(/\A#{Regexp.escape(expected_message)}\z/) {}
end

When('I fill the contact form with:') do |table|
  data = table.rows_hash
  within(find_open_modal('#exampleModal')) do
    fill_in 'recipient-email', with: data.fetch('Email')
    fill_in 'recipient-name', with: data.fetch('Name')
    fill_in 'message-text', with: data.fetch('Message')
  end
end
