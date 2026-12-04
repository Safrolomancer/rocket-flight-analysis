program rocket_flight_engine_smoke
  use rocket_flight_engine, only: working_real_kind
  implicit none (type, external)

  print '(a,i0)', 'Fortran engine ready. Working precision in decimal digits: ', precision(0.0_working_real_kind)
end program rocket_flight_engine_smoke
