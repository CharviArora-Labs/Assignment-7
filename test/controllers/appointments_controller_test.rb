require "test_helper"

class AppointmentsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @patient = Patient.create!(
      name: "Controller",
      email: "controller@test.com"
    )
  end

  test "creates appointment successfully" do
    post appointments_url, params: {
      appointment: {
        patient_id: @patient.id,
        start_time: "2026-01-01T14:00:00",
        end_time: "2026-01-01T15:00:00"
      }
    }

    assert_response :created
  end

  test "returns 422 for overlap" do
    Appointment.create!(
      patient: @patient,
      start_time: "2026-01-01T10:00:00",
      end_time: "2026-01-01T11:00:00"
    )

    post appointments_url, params: {
      appointment: {
        patient_id: @patient.id,
        start_time: "2026-01-01T10:30:00",
        end_time: "2026-01-01T11:30:00"
      }
    }

    assert_response :unprocessable_entity
  end
end
