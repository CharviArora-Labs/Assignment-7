require "test_helper"
class AppointmentTest < ActiveSupport::TestCase
  test "end_time must be after start_time" do
    start_time = Time.zone.parse("2026-01-01 10:00")
    end_time = Time.zone.parse("2026-01-01 09:00")

    appointment = Appointment.new(
      start_time: start_time,
      end_time: end_time
    )

    assert_not appointment.valid?
  end
end
