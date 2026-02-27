# Assignment 07 – Test Summary

## Run command

From the app root (`App_main`):

```bash
rails test
```

Or:

```bash
bin/rails test
```

## Fix for “no such table: action_text_rich_texts”

Tests were failing because `fixtures :all` in `test_helper.rb` loads every fixture under `test/fixtures/`, including `action_text/rich_texts.yml`. That fixture expects the `action_text_rich_texts` table, which does not exist unless Action Text is installed.

**Fix applied:** The unused fixture was removed: `test/fixtures/action_text/rich_texts.yml`. No model uses `has_rich_text`, so the app does not need this table or fixture. After removing it, the test suite runs without that error.

**Alternative:** If you prefer to keep Action Text fixtures, install the tables and run migrations for test:

```bash
bin/rails action_text:install
bin/rails db:migrate
bin/rails db:test:prepare
```

Then restore the fixture file if desired.

---

## Test summary

| Layer      | File                                      | Tests | What’s covered |
|-----------|--------------------------------------------|-------|----------------|
| **Models**  | `test/models/patient_test.rb`             | 3     | Validation boundaries: valid save, invalid without name, email uniqueness |
| **Models**  | `test/models/appointment_test.rb`         | 1     | Validation boundary: end_time must be after start_time |
| **Services**| `test/services/appointment_booking_service_test.rb` | 2 | Overlap conflicts: allows non-overlapping slot, rejects overlapping slot with expected error |
| **Controllers** | `test/controllers/appointments_controller_test.rb` | 2 | Response codes: 201 on success, 422 on overlap |

**Total:** 8 tests across models, services, and controllers.

- **Positive coverage:** valid patient, valid non-overlapping appointment, controller 201.
- **Negative coverage:** missing name, duplicate email, end before start, overlapping appointment, controller 422.

## Deterministic tests

- All times use fixed values (e.g. `2026-01-01 10:00`) so results do not depend on the system clock.
- No random or time-dependent assertions, which avoids flakiness.

## Completion criteria

- Test suite passes consistently after removing the Action Text fixture (or after installing Action Text and running migrations).
- Each layer has both success and failure paths.
- This document explains the run command and the fix for the `action_text_rich_texts` error.

## Self-check answers

1. **Highest-risk failure path** – Overlap rejection (service + controller). If overlap checks are wrong, double-bookings can occur.
2. **Avoiding flaky time tests** – Use fixed timestamps in the test process (e.g. `Time.zone.parse("2026-01-01 10:00")`); do not use `Time.now` or similar for assertions.
3. **Behavior validated in service tests** – The booking service allows non-overlapping appointments and rejects overlapping ones, returning a clear error message when the slot is unavailable.
