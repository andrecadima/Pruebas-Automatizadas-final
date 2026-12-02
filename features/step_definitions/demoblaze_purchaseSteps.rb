Given('the {string} form is open') do |title|
  click_button('Place Order', exact: true)
  find_open_modal('#orderModal').find('h5.modal-title', exact_text: title)
end

When('I open the Place Order form') do
  click_button('Place Order', exact: true)
end

When('I enter these purchase details:') do |table|
  fill_purchase_form(table.rows_hash)
end

When('I submit the purchase') do
  submit_purchase_form
end

When('I close the Place order form') do
  close_named_modal('#orderModal', 'Close')
end

Then('the {string} form is hidden') do |title|
  page.assert_no_selector('#orderModal h5.modal-title', exact_text: title)
end

Then('the order confirmation title is {string}') do |title|
  page.assert_selector('.sweet-alert h2', exact_text: title)
end

Then('the receipt shows an amount of {int} USD') do |total|
  find('.sweet-alert p').assert_text(/\bAmount:\s*#{total} USD(?=\s|\z)/)
end

Then('the receipt shows the customer {string}') do |name|
  find('.sweet-alert p').assert_text(/\bName:\s*#{Regexp.escape(name)}(?=\s+Date:|\z)/)
end

Then('the receipt includes a numeric order ID') do
  find('.sweet-alert p').assert_text(/\AId:\s*\d+(?=\s+Amount:)/)
end

Given('a purchase receipt is displayed for an order with these details:') do |table|
  click_button('Place Order', exact: true)
  fill_purchase_form(table.rows_hash)
  submit_purchase_form
  find('.sweet-alert h2', exact_text: 'Thank you for your purchase!')
end

When('I select {string} on the purchase receipt') do |label|
  within('.sweet-alert') { click_button(label, exact: true) }
end

Then('the purchase receipt is hidden') do
  page.assert_no_selector('.sweet-alert')
end

Then('the {string} form remains open with {string} empty') do |title, field|
  within('#orderModal.show') do
    page.assert_selector('h5.modal-title', exact_text: title)
    page.assert_selector(:field, DemoblazeCheckout::FIELDS.fetch(field), with: '')
  end
end
