When('I add these products to the cart:') do |table|
  table.hashes.each do |row|
    add_catalog_product_to_cart(row.fetch('Product'))
    open_store_home
  end
end

Then('I should see these products in the cart:') do |table|
  table.hashes.each { |row| assert_cart_contains(row.fetch('Product')) }
end
