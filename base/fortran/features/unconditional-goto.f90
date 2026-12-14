program unconditional_goto
  implicit none
  print '(A)', process(.true., .true.)
  print '(A)', process(.false., .true.)
contains
  function process(ok1, ok2) result(outcome)
    logical, intent(in) :: ok1, ok2
    character(len=:), allocatable :: outcome
    if (.not. ok1) then
      outcome = 'err1'
      goto 900
    end if
    if (.not. ok2) then
      outcome = 'err2'
      goto 900
    end if
    outcome = 'ok'
900 outcome = outcome // '+cleaned'
  end function process
end program unconditional_goto
