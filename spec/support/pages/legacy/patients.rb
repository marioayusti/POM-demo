# frozen_string_literal: true

module Legacy
  module Pages
    # Patients list of the LEGACY front-end: an HTML table plus a separate
    # /patients/new form page.
    class Patients < BasePage
      set_url '/patients'

      element :table, '#patients-table'

      def open
        load
      end

      def add(patient)
        click_on 'Add new patient'
        assert_no_text('Loading...')

        fill_in 'patient_first_name', with: patient.first_name
        fill_in 'patient_last_name',  with: patient.last_name
        fill_in 'patient_mrn',        with: patient.mrn

        click_on 'Save'
        assert_no_text('Loading...')
      end

      def expect_patient_added
        expect(page).to have_content(ClinicPad::TestData::LEGACY_SUCCESS_BANNER)
      end

      def expect_patient_listed(patient)
        row = table.find('tr', text: patient.mrn)
        expect(row).to have_text(patient.last_name)
      end
    end
  end
end
