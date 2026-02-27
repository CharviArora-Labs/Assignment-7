class AppointmentsController < ApplicationController
  def create
    patient = Patient.find(params[:appointment][:patient_id])

    service = AppointmentBookingService.new

    result = service.call(
      patient: patient,
      start_time: Time.zone.parse(params[:appointment][:start_time]),
      end_time: Time.zone.parse(params[:appointment][:end_time])
    )

    if result.success?
      render json: result.appointment, status: :created
    else
      render json: { error: result.error }, status: :unprocessable_entity
    end
  end
end
