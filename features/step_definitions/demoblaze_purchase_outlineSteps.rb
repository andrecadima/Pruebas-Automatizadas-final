When('I add {string} to the cart for purchase outline') do |product_name|
  add_catalog_product_to_cart(product_name)
end

Then('the cart should display {string} for purchase outline') do |product_name|
  assert_cart_contains(product_name)
end

When('I complete the purchase outline form with {string}, {string}, {string}, {string}, {string} and {string}') do |name, country, city, card, month, year|
  fill_purchase_form(
    'Name' => name, 'Country' => country, 'City' => city,
    'Credit Card' => card, 'Month' => month, 'Year' => year
  )
end

Then('the purchase outline success message should be {string}') do |expected_message|
  find('.sweet-alert h2').assert_text(expected_message, exact: true)
end
