program string_literals
  implicit none
  character(len=:), allocatable :: greeting
  greeting = "Hello, ""world""" // new_line('a')
  write(*, '(A)', advance='no') greeting
  print '(I0)', len(greeting)
end program string_literals
