# frozen_string_literal: true

# Shared parent for every SitePrism::Page in the suite.
# (Same BasePage we extracted in qa-regression — see spec/support/pages/base_page.rb there.)
class BasePage < SitePrism::Page
  # Capybara::RSpecMatchers gives the waiting `have_*` matchers; without it
  # `expect(page).not_to have_css(...)` doesn't wait for elements to disappear.
  include RSpec::Matchers
  include Capybara::RSpecMatchers

  # Re-pin Capybara's `within`/`all` — RSpec::Matchers aliases both away.
  def within(...)
    page.within(...)
  end

  def all(...)
    page.all(...)
  end
end
