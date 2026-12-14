program restrict_qualifiers
  implicit none
  integer :: output(4) = [1, 2, 3, 4]
  integer :: input(4) = [5, 10, 15, 20]

  call add_scaled(output, input, 2, 4)
  print '(4(I0,1X))', output
contains
  ! Non-pointer dummy arguments are guaranteed non-aliasing (like C restrict)
  subroutine add_scaled(output, input, scale, length)
    integer, intent(in) :: scale, length
    integer, intent(inout) :: output(length)
    integer, intent(in) :: input(length)
    output = output + input * scale
  end subroutine add_scaled
end program restrict_qualifiers
