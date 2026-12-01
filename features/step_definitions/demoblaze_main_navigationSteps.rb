When('I click on {string} from the menu') do |menu_option|
  click_store_menu(menu_option)
end

Then('I see the {string} section') do |menu_option|
  case menu_option
  when 'Home'
    assert_store_home
    page.assert_selector('#tbodyid h4.card-title', minimum: 1)
  when 'Contact'
    assert_contact_form
  when 'About us'
    within('#videoModal') do
      find('h5.modal-title').assert_text(menu_option, exact: true)
      page.assert_selector('#example-video')
    end
  when 'Cart'
    page.assert_current_path('/cart.html', ignore_query: true)
    page.assert_selector('h2', exact_text: 'Products')
  when 'Log in'
    within('#logInModal') do
      find('h5.modal-title').assert_text(menu_option, exact: true)
      page.assert_selector(:field, 'loginusername')
      page.assert_selector(:field, 'loginpassword')
    end
  when 'Sign up'
    within('#signInModal') do
      find('h5.modal-title').assert_text(menu_option, exact: true)
      page.assert_selector(:field, 'sign-username')
      page.assert_selector(:field, 'sign-password')
    end
  else
    raise ArgumentError, "Unknown menu option: #{menu_option}"
  end
end
