# frozen_string_literal: true

module Legacy
  module Pages
    # Sign-in page of the LEGACY front-end (classic Rails ERB form).
    class Login < BasePage
      set_url '/login'

      element :email_input,    '#session_email'
      element :password_input, '#session_password'

      def log_in(user)
        load
        email_input.fill_in(with: user.email)
        password_input.fill_in(with: user.password)
        click_on 'Log in'
      end

      def expect_logged_in(user)
        expect(page).to have_content("Signed in as #{user.email}")
      end
    end
  end
end
