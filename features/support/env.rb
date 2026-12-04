require 'capybara'
require 'capybara/cucumber'
require 'dotenv'
require 'rspec/expectations'
require 'selenium-webdriver'

Dotenv.load

Capybara.app_host = ENV.fetch('BASE_URL', 'https://www.demoblaze.com')
Capybara.default_max_wait_time = 15
Capybara.run_server = false
ENV['SE_SKIP_DRIVER_IN_PATH'] ||= 'true'

Capybara.register_driver :selenium_chrome do |app|
  options = Selenium::WebDriver::Chrome::Options.new
  options.page_load_strategy = :eager
  options.add_argument('--headless=new') unless ENV['HEADLESS'] == '0'
  options.add_argument('--window-size=1400,900')
  options.add_argument('--disable-gpu')
  options.add_argument('--no-sandbox')
  options.add_argument('--disable-dev-shm-usage')

  driver_path = ENV['CHROMEDRIVER_PATH']
  service = Selenium::WebDriver::Service.chrome(path: driver_path) unless driver_path.to_s.empty?
  Capybara::Selenium::Driver.new(app, browser: :chrome, options: options, service: service)
end

Capybara.default_driver = :selenium_chrome
