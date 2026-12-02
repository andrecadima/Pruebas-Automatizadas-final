Given('the detail page for {string} is open') do |product|
  open_catalog_product(product)
  find('#tbodyid h2.name', exact_text: product)
end

When('I select {string} on the product detail') do |label|
  click_add_to_cart(label)
end
