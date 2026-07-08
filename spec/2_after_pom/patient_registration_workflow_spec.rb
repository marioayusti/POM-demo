# frozen_string_literal: true

# End-to-end regression for the ClinicPad patient registration workflow.
#
# Covers the happy path a receptionist walks through: signing in, registering
# a new patient, and finding that patient in the directory.
#
# UI interactions live entirely behind the page objects in
# `spec/support/pages/**`; this file should read as a workflow narrative,
# not as a script of XPaths.
#
# NOTE for the demo: this spec has NO selector, NO route and NO button label
# in it. Run it against either front-end — nothing here changes:
#
#   FRONTEND=legacy rspec spec/2_after_pom
#   FRONTEND=modern rspec spec/2_after_pom
#
# rubocop:disable RSpec/InstanceVariable, RSpec/BeforeAfterAll
# Shared instance vars are intentional: the patient fixture must keep the
# same generated values (MRN, names) across every ordered example so each one
# operates on the record the previous one created. `let` resets between
# examples and would produce divergent fake data.
RSpec.describe 'Patient registration workflow', :js, :regression, order: :defined, type: :feature do
  before(:all) do
    @patient = build(:patient)
  end

  let(:user) { build(:user) }

  # Pages.front_end resolves to Legacy::Pages or Modern::Pages (ENV switch).
  let(:login)    { Pages.front_end::Login.new }
  let(:patients) { Pages.front_end::Patients.new }

  it 'signs the receptionist in' do
    login.log_in(user)
    login.expect_logged_in(user)
  end

  it 'registers the new patient' do # rubocop:disable RSpec/NoExpectationExample
    login.log_in(user)
    patients.open
    patients.add(@patient)
    patients.expect_patient_added
  end

  it 'finds the patient in the directory' do # rubocop:disable RSpec/NoExpectationExample
    login.log_in(user)
    patients.open
    patients.expect_patient_listed(@patient)
  end
end
# rubocop:enable RSpec/InstanceVariable, RSpec/BeforeAfterAll
