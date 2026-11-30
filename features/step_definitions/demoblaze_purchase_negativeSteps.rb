When('I add {string} to the cart for negative purchase test') do |product_name|
  add_catalog_product_to_cart(product_name)
end

Then('the cart should display {string} for negative purchase test') do |product_name|
  assert_cart_contains(product_name)
end

When('I complete the negative purchase form leaving {string} empty') do |missing_field|
  data = {
    'Name' => 'QA Negative Tester',
    'Country' => 'Bolivia',
    'City' => 'Cochabamba',
    'Credit Card' => '1234567890123456',
    'Month' => '12',
    'Year' => '2026'
  }
  data.fetch(missing_field)
  fill_purchase_form(data.merge(missing_field => ''))
end

Then('the system should handle the missing {string} field in the purchase form') do |missing_field|
  accept_alert(/\APlease fill out Name and Creditcard\.\z/) {}
  within('#orderModal') do
    page.assert_selector(:field, DemoblazeCheckout::FIELDS.fetch(missing_field), with: '')
  end
end
