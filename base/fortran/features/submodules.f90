module math_module
  implicit none
  interface
    module subroutine run_tests()
    end subroutine run_tests
  end interface
contains
  integer function square(x)
    integer, intent(in) :: x
    square = x * x
  end function square
end module math_module

submodule (math_module) test
  implicit none
contains
  module subroutine run_tests()
    if (square(5) /= 25) error stop 'square(5) failed'
    print '(A)', 'passed'
  end subroutine run_tests
end submodule test

program submodules
  use math_module, only: square, run_tests
  implicit none
  print '(I0)', square(5)
  call run_tests()
end program submodules
