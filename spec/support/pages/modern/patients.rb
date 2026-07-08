# frozen_string_literal: true

module Modern
  module Pages
    # Patient directory of the MODERN front-end: a card grid with a modal
    # form (the legacy table and /patients/new page no longer exist).
    #
    # Same public API as Legacy::Pages::Patients — open / add /
    # expect_patient_added / expect_patient_listed — so the spec files
    # don't change; only this class knows the new DOM.
    class Patients < BasePage
      set_url '/directory/patients'

      element  :new_patient_button, '[data-testid="new-patient-button"]'
      section  :form_modal, '[data-testid="patient-form-modal"]' do
        element :first_name_input, '[data-testid="first-name-input"]'
        element :last_name_input,  '[data-testid="last-name-input"]'
        element :mrn_input,        '[data-testid="mrn-input"]'
        element :create_button,    '[data-testid="create-patient-button"]'
      end
      elements :patient_cards, '[data-testid="patient-card"]'

      def open
        load
      end

      def add(patient)
        new_patient_button.click

        form_modal.first_name_input.fill_in(with: patient.first_name)
        form_modal.last_name_input.fill_in(with: patient.last_name)
        form_modal.mrn_input.fill_in(with: patient.mrn)
        form_modal.create_button.click
      end

      def expect_patient_added
        expect(page).to have_css('[data-testid="toast-success"]',
                                 text: ClinicPad::TestData::MODERN_SUCCESS_TOAST)
      end

      def expect_patient_listed(patient)
        card = page.find('[data-testid="patient-card"]', text: patient.mrn)
        expect(card).to have_text(patient.last_name)
      end
    end
  end
end
