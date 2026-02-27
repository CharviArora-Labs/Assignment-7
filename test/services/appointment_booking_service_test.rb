require "test_helper"

class AppointmentBookingServiceTest < ActiveSupport::TestCase
  setup do
    @patient = Patient.create!(
      name: "Test",
      email: "test@test.com"
    )

    @existing_start = Time.zone.parse("2026-01-01 10:00")
    @existing_end = Time.zone.parse("2026-01-01 11:00")

    Appointment.create!(
      patient: @patient,
      start_time: @existing_start,
      end_time: @existing_end
    )

    @service = AppointmentBookingService.new
  end

  test "allows non-overlapping appointment" do
    result = @service.call(
      patient: @patient,
      start_time: Time.zone.parse("2026-01-01 12:00"),
      end_time: Time.zone.parse("2026-01-01 13:00")
    )

    assert result.success?
  end

  test "rejects overlapping appointment" do
    result = @service.call(
      patient: @patient,
      start_time: Time.zone.parse("2026-01-01 10:30"),
      end_time: Time.zone.parse("2026-01-01 11:30")
    )

    assert_not result.success?
    assert_equal "Time slot unavailable", result.error
  end
end
