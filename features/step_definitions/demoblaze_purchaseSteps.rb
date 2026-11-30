Then('I should see the product {string} in the cart') do |product_name|
  expect(page).to have_selector(:xpath, "//td[normalize-space()='#{product_name}']", wait: 10)

end

When('I open the purchase form') do
  click_button('Place Order', exact: true)
end

Then('the place order modal should be displayed') do
  expect(page).to have_css('#orderModal.show')
end

When('I close the purchase form') do
  within(find_open_modal('#orderModal')) { click_button('Close', exact: true) }
  expect(page).to have_no_css('#orderModal')
end

When('I fill in the purchase form with:') do |table|
  data = table.rows_hash
  within(find_open_modal('#orderModal')) do
    fill_in 'name', with: data.fetch('Name')
    fill_in 'country', with: data.fetch('Country')
    fill_in 'city', with: data.fetch('City')
    fill_in 'card', with: data.fetch('Credit Card')
    fill_in 'month', with: data.fetch('Month')
    fill_in 'year', with: data.fetch('Year')
  end
end

When('I submit the purchase form') do
  within('#orderModal') { click_button('Purchase', exact: true) }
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
