Then('I see the product {string} in the cart') do |product_name|
  assert_cart_contains(product_name)
end

When('I delete the product {string} from the cart') do |product_name|
  row = find('tbody#tbodyid tr') { |item| item.has_css?('td', exact_text: product_name, wait: 0) }
  within(row) { click_link('Delete', exact: true) }
end

Then('I should not see the product {string} in the cart') do |product_name|
  page.assert_no_selector('tbody#tbodyid td', exact_text: product_name)
end

Given('my shopping cart is empty') do
  start_with_empty_cart
end
