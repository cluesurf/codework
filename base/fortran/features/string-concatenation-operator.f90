program string_concatenation_operator
  implicit none
  character(len=*), parameter :: first = 'Ada'
  character(len=*), parameter :: last = 'Lovelace'
  character(len=:), allocatable :: full_name

  full_name = first // ' ' // last
  print '(A)', full_name
  print '(A)', 'v' // '2'
end program string_concatenation_operator
