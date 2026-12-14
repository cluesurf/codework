program bitwise_operators
  implicit none
  integer, parameter :: mask_a = int(b'1100')
  integer, parameter :: mask_b = int(b'1010')
  integer, parameter :: four_bits = int(b'1111')

  print '(I0)', iand(mask_a, mask_b)
  print '(I0)', ior(mask_a, mask_b)
  print '(I0)', ieor(mask_a, mask_b)
  print '(I0)', iand(not(mask_a), four_bits)
end program bitwise_operators
