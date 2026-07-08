# frozen_string_literal: true

# ---------------------------------------------------------------------------
# BEFORE the refactor — this is how the spec looked (same style as the old
# oncology_questionnaire_workflow_spec.rb):
#
#   * one giant example doing the whole workflow
#   * raw selectors and XPaths inline, tied to the LEGACY front-end
#   * duplicated steps (log in appears in every scenario)
#   * comments used as section markers because the code can't explain itself
#
# If the front-end changes, EVERY line below that mentions an id, an XPath or
# a button label has to be found and edited — in this file and in every other
# spec file that repeats them.
# ---------------------------------------------------------------------------
RSpec.describe 'Patient registration', :js, type: :feature do
  let(:user)    { build(:user) }
  let(:patient) { build(:patient) }

  it 'user registers a patient and validates the list' do
    # Log in
    visit '/login'
    fill_in 'session_email', with: user.email
    fill_in 'session_password', with: user.password
    click_on 'Log in'
    expect(page).to have_content("Signed in as #{user.email}")

    # Add patient
    click_on 'Add new patient'
    expect(page).not_to have_content('Loading...')
    fill_in 'patient_first_name', with: patient.first_name
    fill_in 'patient_last_name', with: patient.last_name
    fill_in 'patient_mrn', with: patient.mrn
    click_on 'Save'
    expect(page).not_to have_content('Loading...')
    expect(page).to have_content('Patient successfully added')

    # Check the patient appears in the table
    expect(page).to have_xpath(
      "//table[@id='patients-table']//tr[td[text()='#{patient.last_name}'] " \
      "and td[text()='#{patient.mrn}']]"
    )
  end

  it 'user searches for an existing patient' do
    # Log in (duplicated — same 5 lines as above, in every scenario)
    visit '/login'
    fill_in 'session_email', with: user.email
    fill_in 'session_password', with: user.password
    click_on 'Log in'
    expect(page).to have_content("Signed in as #{user.email}")

    # Find the row in the table
    row = find(:xpath, "//table[@id='patients-table']//tr[td[text()='#{patient.mrn}']]")
    expect(row).to have_text(patient.last_name)
  end
end
