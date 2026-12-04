program test_precision
  use rocket_flight_engine, only: working_real_kind
  implicit none (type, external)

  if (precision(0.0_working_real_kind) < 15) error stop 'Working precision must provide at least 15 decimal digits'
  if (range(0.0_working_real_kind) < 307) error stop 'Working precision must provide a decimal exponent range of 307'
end program test_precision
