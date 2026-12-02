Then('the cart displays the {string} and {string} headings') do |products, total|
  within('#page-wrapper') do
    page.assert_selector('h2', exact_text: products)
    page.assert_selector('h2', exact_text: total)
  end
end

Then('the {string} dialog shows the username and password fields') do |title|
  modal, username, password = DemoblazeTestAccounts::FORMS.fetch(title)
  within("#{modal}.show") do
    page.assert_selector('h5.modal-title', exact_text: title)
    page.assert_selector(:field, username)
    page.assert_selector(:field, password, type: 'password')
  end
end
