require 'fileutils'
require 'securerandom'

Around do |_scenario, run|
  session = Capybara::Session.new(Capybara.default_driver)
  Capybara.using_session(session) { run.call }
ensure
  session&.driver&.quit
end

Before('@unique_signup') do
  @signup_username = "qa_signup_#{SecureRandom.hex(8)}"
end

After do |scenario|
  if scenario.failed?
    begin
      # An unexpected JavaScript alert blocks the screenshot and page source.
      page.driver.browser.switch_to.alert.dismiss
    rescue Selenium::WebDriver::Error::NoSuchAlertError
      nil
    end

    FileUtils.mkdir_p('reports')
    name = scenario.name.gsub(/[^A-Za-z0-9_-]+/, '_')[0, 80]
    evidence = File.join('reports', "#{name}-#{SecureRandom.hex(4)}")
    save_screenshot("#{evidence}.png")
    save_page("#{evidence}.html")
  end
rescue StandardError => error
  warn "Could not save failure evidence (#{error.class})"
end
