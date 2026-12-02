When('I select the {string} logo') do |label|
  find('#nava', exact_text: label).click
end
