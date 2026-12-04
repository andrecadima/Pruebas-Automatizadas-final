Then('the cart displays the {string} and {string} headings') do |products, total|
  click_store_menu('Cart') unless page.has_css?('#page-wrapper h2', exact_text: products, wait: 2)
  page.assert_selector('#page-wrapper h2', exact_text: products, wait: Capybara.default_max_wait_time)
  page.assert_selector('#page-wrapper h2', exact_text: total, wait: Capybara.default_max_wait_time)
end

Then('the {string} dialog shows the username and password fields') do |title|
  modal, username, password = DemoblazeTestAccounts::FORMS.fetch(title)
  within("#{modal}.show") do
    page.assert_selector('h5.modal-title', exact_text: title)
    page.assert_selector(:field, username)
    page.assert_selector(:field, password, type: 'password')
  end
end
