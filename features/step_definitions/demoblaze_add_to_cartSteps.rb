When('I click on the {string} product') do |product_name|
  open_catalog_product(product_name)
end

Then('the product detail page should be displayed for {string}') do |expected_product|
  page.assert_selector('#tbodyid h2.name', exact_text: expected_product)
end

When('I click on the Add to cart button') do
  click_add_to_cart
end
