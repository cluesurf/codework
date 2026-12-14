program boolean_compression
  implicit none
  integer, parameter :: values(5) = [10, 20, 30, 40, 50]
  logical, parameter :: mask(5) = [.true., .false., .true., .false., .true.]
  integer, allocatable :: kept(:), empty(:)

  kept = pack(values, mask)
  empty = pack([1, 2, 3], [.false., .false., .false.])

  print '(3(I0,1X))', kept
  print '(I0)', size(empty)
end program boolean_compression
