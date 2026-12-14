program short_circuit_logic
  implicit none
  integer :: probe_count = 0
  logical :: divides_zero, short_or

  ! Fortran 2023 conditional expressions guarantee short-circuit evaluation
  divides_zero = safe_divides(0, 10)
  short_or = (.true. ? .true. : probe_side_effect())
  print '(L1,1X,L1,1X,I0)', divides_zero, short_or, probe_count
contains
  logical function safe_divides(divisor, dividend)
    integer, intent(in) :: divisor, dividend
    safe_divides = (divisor /= 0 ? mod(dividend, divisor) == 0 : .false.)
  end function safe_divides

  logical function probe_side_effect()
    probe_count = probe_count + 1
    probe_side_effect = .true.
  end function probe_side_effect
end program short_circuit_logic
