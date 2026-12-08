module DemoblazeStore
  CART_PRODUCT_WAIT = 45

  def open_store_home
    retries ||= 0
    visit('/')
    find('#nava', exact_text: 'PRODUCT STORE')
  rescue Net::ReadTimeout, Selenium::WebDriver::Error::UnknownError, Errno::ECONNRESET, Capybara::ElementNotFound => e
    if (retries += 1) <= 3
      sleep 1
      retry
    else
      raise e
    end
  end

  def click_store_menu(label)
    within('nav.navbar') { click_link(label, exact: label != 'Home') }
  end

  def open_catalog_product(product_name)
    retries ||= 0
    within('#tbodyid') do
      find('h4.card-title a', text: product_name, exact_text: true, wait: Capybara.default_max_wait_time).click
    end
  rescue Capybara::ElementNotFound, Selenium::WebDriver::Error::StaleElementReferenceError => e
    if (retries += 1) <= 2
      sleep 1
      open_store_home
      retry
    else
      raise e
    end
  end

  def click_add_to_cart(label = 'Add to cart')
    within('#tbodyid') { click_link(label, exact: true) }
  end

  def add_catalog_product_to_cart(product_name)
    open_catalog_product(product_name)
    pause_for_demo
    accept_alert(/\AProduct added\.?\z/, wait: Capybara.default_max_wait_time) { click_add_to_cart }
  end

  def cart_product_cell(product_name)
    within('#page-wrapper tbody#tbodyid') do
      find(:xpath, './tr/td[2]', exact_text: product_name, wait: CART_PRODUCT_WAIT)
    end
  end

  def open_cart_with_product(product_name)
    click_store_menu('Cart')
    cart_product_cell(product_name)
  rescue Capybara::ElementNotFound
    cart_table = '#page-wrapper tbody#tbodyid'
    raise unless page.has_selector?(cart_table, visible: :all, wait: 0) &&
                 page.has_no_selector?("#{cart_table} tr", visible: :all, wait: 0)

    # Retry the cart read without submitting another add-to-cart request.
    page.refresh
    cart_product_cell(product_name)
  end

  def assert_cart_price(product_name, price)
    row = cart_product_cell(product_name).find(:xpath, '..')
    row.assert_selector(:xpath, './td[3]', exact_text: price.to_s)
  end

  def assert_cart_products_and_prices(table)
    entries = table.hashes
    entries.each { |row| assert_cart_price(row.fetch('Product'), row.fetch('Price')) }
    page.assert_selector('#page-wrapper tbody#tbodyid tr', count: entries.length)
  end

  def add_catalog_products(table)
    table.hashes.each do |row|
      add_catalog_product_to_cart(row.fetch('Product'))
      open_store_home
    end
  end
end

World(DemoblazeStore)
