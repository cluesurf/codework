program manual_deallocation
  implicit none
  integer, pointer :: values(:) => null()
  integer :: total

  allocate(values(4))
  values = [5, 10, 15, 20]
  total = sum(values)

  deallocate(values)
  values => null()
  print '(I0,1X,L1)', total, associated(values)
end program manual_deallocation
