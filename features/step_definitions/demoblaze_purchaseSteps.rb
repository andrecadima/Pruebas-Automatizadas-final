Then('I should see the product {string} in the cart') do |product_name|
  expect(page).to have_selector(:xpath, "//td[normalize-space()='#{product_name}']", wait: 10)

end

When('I click on the {string} button') do |button_text|
  find(:xpath, "//button[normalize-space()='#{button_text}']", wait: 10).click
puts "***CLICKED ON BUTTON: #{button_text}"
end

Then('the place order modal should be displayed') do
  modal = find(:css, '#orderModal', visible: true, wait: 10)
  expect(modal).to be_visible

end

When('I close the purchase form') do
  within(find_open_modal('#orderModal')) { click_button('Close', exact: true) }
  expect(page).to have_no_css('#orderModal')
end

When('I fill in the purchase form with:') do |table|
  data = table.rows_hash

  find(:css, '#name', wait: 10).set(data['Name'])
  find(:css, '#country', wait: 10).set(data['Country'])
  find(:css, '#city', wait: 10).set(data['City'])
  find(:css, '#card', wait: 10).set(data['Credit Card'])
  find(:css, '#month', wait: 10).set(data['Month'])
  find(:css, '#year', wait: 10).set(data['Year'])


end

Then('the success message should be {string}') do |expected_message|
  expect(page).to have_css('.sweet-alert h2', exact_text: expected_message)
end

Then('the purchase confirmation should show a total of {int} USD') do |total|
  expect(page).to have_css('.sweet-alert p', text: "Amount: #{total} USD")
end

When('I acknowledge the purchase confirmation') do
  within('.sweet-alert') { click_button('OK') }
end

Then('I should remain on the cart page after purchase') do
  expect(page).to have_no_css('.sweet-alert')
  expect(page).to have_current_path('/cart.html', ignore_query: true)
end
