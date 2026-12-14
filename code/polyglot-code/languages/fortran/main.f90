program main
  implicit none
  integer :: i
  integer(8) :: a, b, t, f

  print '(A)', 'Hello, World! - Rayyan Anwar'

  write (*, '(A)', advance='no') 'Fibonacci(10):'
  a = 0; b = 1
  do i = 1, 10
    write (*, '(A,I0)', advance='no') ' ', a
    t = a + b; a = b; b = t
  end do
  print *

  f = 1
  do i = 2, 5
    f = f * i
  end do
  write (*, '(A,I0)') 'Factorial(5): ', f
end program main
