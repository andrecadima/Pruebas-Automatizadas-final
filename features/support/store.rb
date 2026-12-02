module DemoblazeStore
  def open_store_home
    visit('/')
    find('#nava', exact_text: 'PRODUCT STORE')
  end

  def click_store_menu(label)
    within('nav.navbar') { click_link(label, exact: label != 'Home') }
  end

  def open_catalog_product(product_name)
    within('#tbodyid') { click_link(product_name, exact: true) }
  end

  def click_add_to_cart(label = 'Add to cart')
    within('#tbodyid') { click_link(label, exact: true) }
  end

  def add_catalog_product_to_cart(product_name)
    open_catalog_product(product_name)
    accept_alert(/\AProduct added\.?\z/) { click_add_to_cart }
  end

  def cart_product_cell(product_name)
    within('#page-wrapper tbody#tbodyid') do
      find(:xpath, './tr/td[2]', exact_text: product_name)
    end
  end

  def assert_cart_price(product_name, price)
    row = cart_product_cell(product_name).find(:xpath, '..')
    row.assert_selector(:xpath, './td[3]', exact_text: price.to_s)
  end

  def add_catalog_products(table)
    table.hashes.each do |row|
      add_catalog_product_to_cart(row.fetch('Product'))
      open_store_home
    end
  end
end

World(DemoblazeStore)
