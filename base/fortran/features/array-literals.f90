program array_literals
  implicit none
  integer :: length, first_value, last_value
  call inspect_primes(length, first_value, last_value)
  print '(I0,1X,I0,1X,I0)', length, first_value, last_value
contains
  subroutine inspect_primes(count, head, tail)
    integer, intent(out) :: count, head, tail
    integer, parameter :: primes(5) = [2, 3, 5, 7, 11]
    count = size(primes)
    head = primes(1)
    tail = primes(size(primes))
  end subroutine inspect_primes
end program array_literals
