! Legacy Fortran 77 assigned GOTO (compile with: gfortran -std=legacy assigned-labels.f90)
program assigned_labels
  implicit none
  print '(A)', dispatch(1)
  print '(A)', dispatch(2)
contains
  character(len=9) function dispatch(mode)
    integer, intent(in) :: mode
    integer :: target_label
    if (mode == 1) then
      assign 200 to target_label
    else
      assign 300 to target_label
    end if
    goto target_label, (200, 300)
200 dispatch = 'fast_path'
    return
300 dispatch = 'slow_path'
  end function dispatch
end program assigned_labels
