When('I select the {string} category') do |label|
  within('.list-group') { click_link(label, exact: true) }
end

Then('the catalog displays the {string} heading') do |heading|
  page.assert_selector('.list-group #cat', exact_text: heading)
end

Then('the catalog shows {string}') do |product|
  within('#tbodyid') { page.assert_selector('h4.card-title a', exact_text: product) }
end

Then('{string} is absent from the catalog') do |product|
  within('#tbodyid') { page.assert_no_selector('h4.card-title a', exact_text: product) }
end
