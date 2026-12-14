module shape_module
  use, intrinsic :: iso_fortran_env, only: real64
  implicit none
  type, abstract :: shape
  contains
    procedure(area_interface), deferred :: area
    procedure :: summary
  end type shape

  abstract interface
    real(real64) function area_interface(self)
      import :: shape, real64
      class(shape), intent(in) :: self
    end function area_interface
  end interface

  type, extends(shape) :: rectangle
    real(real64) :: width, height
  contains
    procedure :: area => rectangle_area
  end type rectangle
contains
  real(real64) function rectangle_area(self)
    class(rectangle), intent(in) :: self
    rectangle_area = self%width * self%height
  end function rectangle_area

  function summary(self) result(text)
    class(shape), intent(in) :: self
    character(len=:), allocatable :: text
    character(len=32) :: buffer
    write(buffer, '(A,F0.1)') 'area=', self%area()
    text = trim(buffer)
  end function summary
end module shape_module

program abstract_methods
  use shape_module
  implicit none
  type(rectangle) :: box
  box = rectangle(4.0_real64, 5.0_real64)
  print '(A)', box%summary()
end program abstract_methods
