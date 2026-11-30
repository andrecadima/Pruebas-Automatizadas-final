require 'fileutils'
require 'securerandom'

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
  warn "Could not save failure evidence (#{error.class}): #{error.message}"
ensure
  # Starting a new browser also resets browser storage between scenarios.
  Capybara.current_session.driver.quit
end
