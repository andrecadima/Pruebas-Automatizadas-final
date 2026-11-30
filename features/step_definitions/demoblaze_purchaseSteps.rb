Then('I should see the product {string} in the cart') do |product_name|
  assert_cart_contains(product_name)
end

When(/^I open the cart page for (?:negative purchase test|purchase outline)$/) do
  click_store_menu('Cart')
end

When(/^I (?:open the purchase form|click the Place Order button for (?:negative purchase test|purchase outline))$/) do
  click_button('Place Order', exact: true)
end

Then(/^(?:the place order modal should be displayed|the purchase modal should be visible for (?:negative purchase test|purchase outline))$/) do
  page.assert_selector('#orderModal.show')
end

When('I close the purchase form') do
  within(find_open_modal('#orderModal')) { click_button('Close', exact: true) }
  page.assert_no_selector('#orderModal')
end

When('I fill in the purchase form with:') do |table|
  fill_purchase_form(table.rows_hash)
end

When(/^I (?:submit the purchase form|confirm the purchase for (?:negative purchase test|purchase outline))$/) do
  within(find_open_modal('#orderModal')) { click_button('Purchase', exact: true) }
end

Then('the success message should be {string}') do |expected_message|
  find('.sweet-alert h2').assert_text(expected_message, exact: true)
end

Then('the purchase confirmation should show a total of {int} USD') do |total|
  find('.sweet-alert p').assert_text("Amount: #{total} USD")
end

Then('the receipt should show the customer {string}') do |name|
  find('.sweet-alert p').assert_text(/\bName:\s*#{Regexp.escape(name)}(?=\s+Date:|\z)/)
end

Then('the receipt should include an order number') do
  find('.sweet-alert p').assert_text(/\AId:\s*\d+(?=\s+Amount:)/)
end

When('I acknowledge the purchase confirmation') do
  within('.sweet-alert') { click_button('OK', exact: true) }
end

Then('I should remain on the cart page after purchase') do
  page.assert_no_selector('.sweet-alert')
  page.assert_current_path('/cart.html', ignore_query: true)
end
