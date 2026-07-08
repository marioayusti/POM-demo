# frozen_string_literal: true

module Modern
  module Pages
    # Sign-in page of the MODERN front-end (React SPA).
    #
    # Same public API as Legacy::Pages::Login — log_in / expect_logged_in —
    # so no spec file changes when the product migrates. Only the guts differ:
    # new route, data-testid selectors, "Sign in" label, toast feedback.
    class Login < BasePage
      set_url '/auth/sign-in'

      element :email_input,    '[data-testid="email-input"]'
      element :password_input, '[data-testid="password-input"]'
      element :submit_button,  '[data-testid="sign-in-button"]'
      element :toast,          '[data-testid="toast-success"]'

      def log_in(user)
        load
        email_input.fill_in(with: user.email)
        password_input.fill_in(with: user.password)
        submit_button.click
      end

      def expect_logged_in(_user)
        expect(toast).to have_text('Welcome back')
      end
    end
  end
end
