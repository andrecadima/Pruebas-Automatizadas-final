Given('the cart contains these products:') do |table|
  add_catalog_products(table)
  click_store_menu('Cart')
  table.hashes.each { |row| cart_product_cell(row.fetch('Product')) }
end

Given('the cart shows {int} before removal') do |total|
  find('#page-wrapper #totalp', exact_text: total.to_s)
end

Then('the cart lists these products and prices:') do |table|
  assert_cart_products_and_prices(table)
end

Then('the cart shows a total of {int}') do |total|
  page.assert_selector('#page-wrapper #totalp', exact_text: total.to_s)
end
