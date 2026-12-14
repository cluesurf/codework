program foreign_function_declarations
  use, intrinsic :: iso_c_binding, only: c_int
  implicit none
  interface
    integer(c_int) function c_abs(value) bind(c, name='abs')
      import :: c_int
      integer(c_int), value :: value
    end function c_abs
  end interface

  print '(I0)', c_abs(-42_c_int)
  print '(I0)', c_abs(17_c_int)
end program foreign_function_declarations
