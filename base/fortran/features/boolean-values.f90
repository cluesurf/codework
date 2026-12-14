program boolean_values
  implicit none
  logical, parameter :: is_ready = .true.
  logical, parameter :: has_error = .false.
  logical :: can_proceed, has_problem, compared

  can_proceed = is_ready .and. (.not. has_error)
  has_problem = (.not. is_ready) .or. has_error
  compared = .false. .or. (3 > 5)
  ! if (1) print *, 'invalid'  ! compile error: INTEGER is not LOGICAL

  print '(L1,1X,L1,1X,L1)', can_proceed, has_problem, compared
end program boolean_values
