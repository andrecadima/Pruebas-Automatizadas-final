Given('{string} is in my cart') do |product|
  add_catalog_product_to_cart(product)
end

Given('the cart is open with {string} in the product table') do |product|
  click_store_menu('Cart')
  cart_product_cell(product)
end

Given('the cart is open with no products') do
  click_store_menu('Cart')
  page.assert_no_selector('#tbodyid tr')
end

When('I reload the cart') do
  page.refresh
end

Then('the cart lists {string} at {int}') do |product, price|
  assert_cart_price(product, price)
end
