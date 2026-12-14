program radix_literals
  implicit none
  integer, parameter :: from_binary = int(b'101010')
  integer, parameter :: from_octal  = int(o'52')
  integer, parameter :: from_hex    = int(z'2A')
  logical :: all_equal

  all_equal = (from_binary == 42) .and. (from_octal == 42) .and. (from_hex == 42)
  print '(I0,1X,I0,1X,I0,1X,L1)', from_binary, from_octal, from_hex, all_equal
end program radix_literals
