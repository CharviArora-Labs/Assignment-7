class AppointmentBookingService
  Result = Struct.new(:success?, :appointment, :error)

  def call(patient:, start_time:, end_time:)
    return Result.new(false, nil, "Invalid time range") if end_time <= start_time

    overlapping = Appointment.where(
      "(start_time < ?) AND (end_time > ?)",
      end_time,
      start_time
    )

    if overlapping.exists?
      return Result.new(false, nil, "Time slot unavailable")
    end

    appointment = Appointment.new(
      patient: patient,
      start_time: start_time,
      end_time: end_time
    )

    if appointment.save
      Result.new(true, appointment, nil)
    else
      Result.new(false, nil, appointment.errors.full_messages.join(", "))
    end
  end
end
