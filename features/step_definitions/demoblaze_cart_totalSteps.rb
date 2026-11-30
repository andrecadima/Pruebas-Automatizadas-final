When('I add products with prices to the cart:') do |table|
  table.hashes.each do |row|
    product_name = row.fetch('Product')
    product_price = row.fetch('Price')
    add_catalog_product_to_cart(product_name) do
      find('#tbodyid .price-container').assert_text(/\A\$#{Regexp.escape(product_price)}\b/)
    end
    click_store_menu('Cart')
    assert_cart_contains(product_name)
    open_store_home
  end
end

Then('the cart total should be {int}') do |expected_total|
  page.assert_selector('#totalp', exact_text: expected_total.to_s)
end
