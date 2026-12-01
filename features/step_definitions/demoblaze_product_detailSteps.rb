When('I open the product detail page for {string}') do |product_name|
  open_catalog_product(product_name)
end

Then('I see the product name {string}') do |expected_name|
  page.assert_selector('#tbodyid h2.name', exact_text: expected_name)
end

Then('I see the product price {string}') do |expected_price|
  find('#tbodyid .price-container').assert_text(/\A#{Regexp.escape(expected_price)}\b/)
end

Then('I see the {string} button') do |button_text|
  within('#tbodyid') { page.assert_selector(:link, button_text, exact: true) }
end
