program constant_declarations
  implicit none
  integer, parameter :: MAX_RETRIES = 3
  print '(I0)', total_attempts(2)
contains
  integer function total_attempts(extra)
    integer, intent(in) :: extra
    total_attempts = MAX_RETRIES + extra
  end function total_attempts
end program constant_declarations
