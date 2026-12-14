program explicit_line_continuation
  implicit none
  print '(I0)', compute_continued_total()
contains
  integer function compute_continued_total()
    integer :: total
    total = 10 &
      + 20 &
      + 30
    compute_continued_total = total
  end function compute_continued_total
end program explicit_line_continuation
