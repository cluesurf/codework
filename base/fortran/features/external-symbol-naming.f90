module symbol_export_module
  use, intrinsic :: iso_c_binding, only: c_int
  implicit none
contains
  integer(c_int) function compute_total(a, b) bind(c, name='math_sum_v1')
    integer(c_int), value :: a, b
    compute_total = a + b
  end function compute_total
end module symbol_export_module

program external_symbol_naming
  use, intrinsic :: iso_c_binding, only: c_int
  use symbol_export_module, only: compute_total
  implicit none
  print '(I0)', compute_total(11_c_int, 9_c_int)
end program external_symbol_naming
