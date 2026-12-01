When('I add the product {string}') do |product_name|
  add_catalog_product_to_cart(product_name)
end

When('I navigate back to the home page') do
  click_store_menu('Home')
end

When('I open the cart page') do
  click_store_menu('Cart')
end

When('I reload the cart page') do
  page.refresh
end

Then('the product {string} should still be present in the cart') do |product_name|
  assert_cart_contains(product_name)
end
