When('I click on the logo') do
  find('#nava').click
end

Then('I should be redirected to the home page') do
  assert_store_home
  page.assert_selector('#tbodyid h4.card-title', minimum: 1)
end

Then('I should be on the cart page') do
  page.assert_current_path('/cart.html', ignore_query: true)
  page.assert_selector('h2', exact_text: 'Products')
end

Then('the cart should still contain the added items') do
  visit('/cart.html')
  assert_cart_contains(@product_added_to_cart)
end

Then('I should be on the product detail page for {string}') do |product_name|
  page.assert_selector('#tbodyid h2.name', exact_text: product_name)
end

Then('the product detail page should be closed') do
  page.assert_no_selector('#tbodyid h2.name')
end

When('I add the product {string} to the cart') do |product_name|
  add_catalog_product_to_cart(product_name)
  @product_added_to_cart = product_name
end
