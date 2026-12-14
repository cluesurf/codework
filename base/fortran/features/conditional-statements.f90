program conditional_statements
  implicit none
  character(len=8) :: log(3)
  integer :: count
  count = 0
  call record_sign(4, log, count)
  call record_sign(0, log, count)
  call record_sign(-9, log, count)
  print '(3(A,1X))', trim(log(1)), trim(log(2)), trim(log(3))
contains
  subroutine record_sign(n, entries, length)
    integer, intent(in) :: n
    character(len=*), intent(inout) :: entries(:)
    integer, intent(inout) :: length
    length = length + 1
    if (n > 0) then
      entries(length) = 'pos'
    else if (n == 0) then
      entries(length) = 'zero'
    else
      entries(length) = 'neg'
    end if
  end subroutine record_sign
end program conditional_statements
