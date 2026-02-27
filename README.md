# App – Appointment Booking API

Rails 8 API-only application for booking patient appointments with overlap validation.

## Features

- **Patients** – Name and unique email
- **Appointments** – Start/end times per patient; end time must be after start time
- **Overlap rules** – A patient cannot have two appointments that overlap in time
- **API** – `POST /appointments` to create a booking (returns 201 or 422)

## Requirements

- Ruby 3.x (compatible with Rails 8.1)
- Bundler

## Setup

```bash
bundle install
rails db:create
rails db:migrate
```

## Running the app

```bash
rails server
```

API base: `http://localhost:3000`

### Create an appointment

```bash
curl -X POST http://localhost:3000/appointments \
  -H "Content-Type: application/json" \
  -d '{
    "appointment": {
      "patient_id": 1,
      "start_time": "2026-01-01T10:00:00",
      "end_time": "2026-01-01T11:00:00"
    }
  }'
```

- **201 Created** – Appointment created
- **422 Unprocessable Entity** – Validation failed (e.g. overlap, invalid times, missing patient)

## Running the test suite

```bash
rails test
```

Covers model validations (Patient, Appointment), `AppointmentBookingService` overlap logic, and controller response codes. See `docs/assignment-07.md` for a test summary.

## Project structure

| Layer        | Location                          |
|-------------|------------------------------------|
| Models      | `app/models/` (Patient, Appointment) |
| Service     | `app/services/appointment_booking_service.rb` |
| Controller  | `app/controllers/appointments_controller.rb`   |
| Routes      | `config/routes.rb` (POST `/appointments`)      |
| Tests       | `test/models/`, `test/services/`, `test/controllers/` |

## Database

- SQLite (development and test)
- Migrations: `db/migrate/`

## License

Private / assignment use.
