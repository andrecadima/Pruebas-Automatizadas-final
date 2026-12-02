When('I remove {string} from the cart') do |product|
  within(cart_product_cell(product).find(:xpath, '..')) do
    click_link('Delete', exact: true)
  end
end

Then('the {string} table in the cart has no product rows') do |heading|
  within('#page-wrapper') do
    page.assert_selector('h2', exact_text: heading)
    page.assert_no_selector('tbody#tbodyid tr')
  end
end
