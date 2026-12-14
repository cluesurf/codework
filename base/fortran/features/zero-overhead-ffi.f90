program zero_overhead_ffi
  use, intrinsic :: iso_c_binding, only: c_double
  implicit none
  interface
    real(c_double) function c_hypot(x, y) bind(c, name='hypot')
      import :: c_double
      real(c_double), value :: x, y
    end function c_hypot
  end interface

  print '(F0.1)', c_hypot(3.0_c_double, 4.0_c_double)
  print '(F0.1)', c_hypot(5.0_c_double, 12.0_c_double)
end program zero_overhead_ffi
