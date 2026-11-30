# frozen_string_literal: true

require "capybara/rspec"
require "selenium-webdriver"

# workaround for https://github.com/teamcapybara/capybara/issues/2865
module ClearStorageWithoutWildcardOrigin
  private

    def execute_cdp(cmd, params = {})
      return super unless cmd == "Storage.clearDataForOrigin" && params[:origin] == "*"

      types = params[:storageTypes].to_s.split(",")
      super("Network.clearBrowserCookies") if types.delete("cookies")

      origin = Capybara.current_session.server&.base_url
      super(cmd, params.merge(origin: origin, storageTypes: types.join(","))) if origin && types.any?
    end
end
Capybara::Selenium::Driver::ChromeDriver.prepend(ClearStorageWithoutWildcardOrigin)

selenium_url = nil
browser = :chrome
# If we're not in CI then run Selenium from Lando. Makes it much easier to
# upgrade versions of Chrome.
unless ENV["CI"]
  selenium_url = "http://127.0.0.1:4445/wd/hub"
  Capybara.server_host = "0.0.0.0"
  Capybara.always_include_port = true
  Capybara.app_host = "http://host.docker.internal"
  browser = :remote
end

Capybara.register_driver(:selenium) do |app|
  browser_options = ::Selenium::WebDriver::Chrome::Options.new(
    args: %w[--disable-gpu --disable-setuid-sandbox --window-size=1920,1080]
  )
  browser_options.add_argument("--headless") unless ENV["RUN_IN_BROWSER"] == "true"

  http_client = Selenium::WebDriver::Remote::Http::Default.new
  http_client.read_timeout = 120
  http_client.open_timeout = 120
  Capybara::Selenium::Driver.new(app,
                                 browser:,
                                 options: browser_options,
                                 http_client:,
                                 url: selenium_url)
end

Capybara.javascript_driver = :selenium
Capybara.default_max_wait_time = 15
