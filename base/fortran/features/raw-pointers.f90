program raw_pointers
  use, intrinsic :: iso_c_binding, only: c_int, c_ptr, c_loc, c_f_pointer
  implicit none
  integer(c_int), target :: count
  type(c_ptr) :: raw_address
  integer(c_int), pointer :: target_view

  count = 10_c_int
  raw_address = c_loc(count)
  call c_f_pointer(raw_address, target_view)
  target_view = 25_c_int
  print '(I0)', count
end program raw_pointers
