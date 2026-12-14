program function_scope
  implicit none
  print '(A)', pick_label(.true.)
  print '(A)', pick_label(.false.)
contains
  function pick_label(flag) result(output)
    logical, intent(in) :: flag
    ! Variables declared in a procedure belong to the whole function scope
    character(len=:), allocatable :: label, output
    label = ''
    if (flag) then
      label = 'ready'
    end if
    output = label
  end function pick_label
end program function_scope
