When('I add products with prices to the cart:') do |table|
  table.hashes.each do |row|
    product_name = row.fetch('Product')
    product_price = row.fetch('Price')
    click_link(product_name, exact: true)
    expect(page).to have_css('#tbodyid .name', exact_text: product_name)
    expect(page).to have_css('#tbodyid .price-container', text: /\A\$#{Regexp.escape(product_price)}\b/)
    accept_alert(/\AProduct added\.?\z/) { click_link('Add to cart', exact: true) }

    click_link('Cart', exact: true)
    expect(page).to have_css('#tbodyid td', exact_text: product_name)
    visit('/')
  end
end

Then('the cart total should be {int}') do |expected_total|
  expect(page).to have_css('#totalp', exact_text: expected_total.to_s)
end
