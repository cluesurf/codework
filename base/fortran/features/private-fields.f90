module secret_counter_module
  implicit none
  type :: secret_counter
    private
    integer :: count = 0
  contains
    procedure, public :: next
  end type secret_counter
contains
  integer function next(self)
    class(secret_counter), intent(inout) :: self
    self%count = self%count + 1
    next = self%count
  end function next
end module secret_counter_module

program private_fields
  use secret_counter_module
  implicit none
  type(secret_counter) :: counter
  print '(I0)', counter%next()
  print '(I0)', counter%next()
  ! print *, counter%count  ! compile error: PRIVATE component
end program private_fields
