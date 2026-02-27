require "test_helper"

class PatientTest < ActiveSupport::TestCase
  test "valid patient saves" do
    patient = Patient.new(name: "John", email: "john@test.com")
    assert patient.valid?
  end

  test "invalid without name" do
    patient = Patient.new(email: "john@test.com")
    assert_not patient.valid?
  end

  test "email must be unique" do
    Patient.create!(name: "A", email: "unique@test.com")
    duplicate = Patient.new(name: "B", email: "unique@test.com")
    assert_not duplicate.valid?
  end
end
