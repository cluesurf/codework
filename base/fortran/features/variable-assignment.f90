program variable_assignment
  implicit none
  print '(I0)', update_score()
contains
  integer function update_score()
    integer :: score
    score = 10
    score = score + 15
    score = 40
    update_score = score
  end function update_score
end program variable_assignment
