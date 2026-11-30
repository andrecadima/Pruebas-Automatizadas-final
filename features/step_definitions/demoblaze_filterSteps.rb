Given('I see the product {string} on the page') do |expected_product|
  within('#tbodyid') { page.assert_selector(:link, expected_product, exact: true) }
end

When('I select the {string} category') do |category_name|
  within('.list-group') { click_link(category_name, exact: true) }
end

Then('I stay on the home page') do
  assert_store_home
end

Then('I see the product {string} in the list') do |expected_product|
  within('#tbodyid') { page.assert_selector(:link, expected_product, exact: true) }
end

Then('the product {string} should not be displayed in the catalog') do |unexpected_product|
  within('#tbodyid') { page.assert_no_selector(:link, unexpected_product, exact: true) }
end
