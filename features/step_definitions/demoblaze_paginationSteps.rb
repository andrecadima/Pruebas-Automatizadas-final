Then(/\Athe (?:first catalog page|catalog) lists exactly:\z/) do |table|
  products = table.hashes.map { |row| row.fetch('Product') }
  within('#tbodyid') do
    products.each { |product| page.assert_selector('h4.card-title a', exact_text: product) }
    page.assert_selector('h4.card-title a', count: products.length)
  end
end

When('I select {string} in the catalog pagination') do |label|
  click_button(label, exact: true)
end
