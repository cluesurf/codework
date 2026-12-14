program keyword_delimited_blocks
  implicit none
  print '(A)', classify_sign(5)
  print '(A)', classify_sign(-2)
  print '(A)', classify_sign(0)
contains
  function classify_sign(n) result(label)
    integer, intent(in) :: n
    character(len=:), allocatable :: label
    if (n > 0) then
      label = 'positive'
    else if (n < 0) then
      label = 'negative'
    else
      label = 'zero'
    end if
  end function classify_sign
end program keyword_delimited_blocks
