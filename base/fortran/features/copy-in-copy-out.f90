program copy_in_copy_out
  implicit none
  integer :: scores(3)
  scores = [6, 99, 15]
  ! Non-contiguous slice into contiguous intent(inout) triggers copy-in/copy-out
  call clamp_and_double(scores(1:3:2))
  print '(I0,1X,I0)', scores(1), scores(3)
contains
  subroutine clamp_and_double(values)
    integer, contiguous, intent(inout) :: values(:)
    integer :: index
    do index = 1, size(values)
      if (values(index) > 10) values(index) = 10
      values(index) = values(index) * 2
    end do
  end subroutine clamp_and_double
end program copy_in_copy_out
