When('I open the detail page for {string}') do |product|
  open_catalog_product(product)
end

Then('the product detail title is {string}') do |title|
  page.assert_selector('#tbodyid h2.name', exact_text: title)
end

Then('the product detail price is {string}') do |price|
  find('#tbodyid h3.price-container').assert_text(/\A#{Regexp.escape(price)}(?=\s|\z)/)
end

Then('the product detail shows the {string} link') do |label|
  within('#tbodyid') { page.assert_selector(:link, label, exact: true) }
end
