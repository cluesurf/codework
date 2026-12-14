program null_literal
  implicit none
  character(len=:), pointer :: nickname => null()
  character(len=3), target :: known_name = 'Ada'

  print '(A)', display_name(nickname)
  nickname => known_name
  print '(A)', display_name(nickname)
contains
  function display_name(value) result(label)
    character(len=:), pointer, intent(in) :: value
    character(len=:), allocatable :: label
    if (.not. associated(value)) then
      label = 'guest'
    else
      label = value
    end if
  end function display_name
end program null_literal
