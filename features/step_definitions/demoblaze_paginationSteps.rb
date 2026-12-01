Given('I am on the first page of products') do
  open_store_home
end

Then('I see these products on the page:') do |table|
  expected_products = table.raw.flatten
  within('#tbodyid') do
    expected_products.each do |product|
      page.assert_selector(:link, product, exact: true)
    end
    page.assert_selector('h4.card-title a.hrefch', count: expected_products.length)
  end
end

When('I click the {string} button') do |button_text|
  click_button(button_text, exact: true)
end
