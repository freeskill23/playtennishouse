/*
# Add per-day-type pension extra person fees

1. Modified Tables
- `settings`: adds four new columns for the per-person surcharge applied when
  the number of guests exceeds the base capacity, one per check-in day type:
  - `pension_weekday_extra_person_fee` (integer, default 100000) — Mon~Thu check-ins
  - `pension_fri_sat_extra_person_fee` (integer, default 100000) — Friday check-ins (금토 1박)
  - `pension_sat_sun_extra_person_fee` (integer, default 100000) — Saturday check-ins (토일 1박)
  - `pension_sun_mon_extra_person_fee` (integer, default 100000) — Sunday check-ins (일월 1박)

2. Security
- No RLS changes: `settings` is an existing single-row settings table already
  exposed to anon/authenticated through existing policies and grants. New
  columns inherit the table-level privileges already granted.

3. Notes
- Defaults of 100000 preserve the previous fixed surcharge (100,000 KRW per
  extra person) so behavior is unchanged until an admin edits the values.
- Idempotent via `IF NOT EXISTS`.
*/

ALTER TABLE settings
  ADD COLUMN IF NOT EXISTS pension_weekday_extra_person_fee integer NOT NULL DEFAULT 100000,
  ADD COLUMN IF NOT EXISTS pension_fri_sat_extra_person_fee integer NOT NULL DEFAULT 100000,
  ADD COLUMN IF NOT EXISTS pension_sat_sun_extra_person_fee integer NOT NULL DEFAULT 100000,
  ADD COLUMN IF NOT EXISTS pension_sun_mon_extra_person_fee integer NOT NULL DEFAULT 100000;
