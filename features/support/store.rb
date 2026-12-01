module DemoblazeStore
  def open_store_home
    visit('/')
    page.assert_selector('#nava')
  end

  def assert_store_home
    page.assert_current_path(%r{\A/(?:index\.html)?\z}, ignore_query: true)
  end

  def click_store_menu(label)
    within('nav.navbar') { click_link(label, exact: label != 'Home') }
  end

  def open_catalog_product(product_name)
    within('#tbodyid') { click_link(product_name, exact: true) }
  end

  def click_add_to_cart
    within('#tbodyid') { click_link('Add to cart', exact: true) }
  end

  def add_catalog_product_to_cart(product_name)
    open_catalog_product(product_name)
    page.assert_selector('#tbodyid h2.name', exact_text: product_name)
    yield if block_given?
    accept_alert(/\AProduct added\.?\z/) { click_add_to_cart }
  end

  def assert_cart_contains(product_name)
    page.assert_selector('tbody#tbodyid td', exact_text: product_name)
  end

  def start_with_empty_cart
    visit('/cart.html')
    # An empty cart has no rows before or after the asynchronous lookup.
    wait = Selenium::WebDriver::Wait.new(timeout: 30, message: 'The cart did not finish loading')
    wait.until do
      page.evaluate_script(<<~JS)
        window.jQuery && jQuery.active === 0 &&
          performance.getEntriesByType('resource').some(entry => new URL(entry.name).pathname === '/viewcart')
      JS
    end
    page.assert_no_selector('tbody#tbodyid tr')
    open_store_home
  end
end

World(DemoblazeStore)
