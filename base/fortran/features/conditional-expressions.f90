program conditional_expressions
  implicit none
  print '(A)', classify(32)
  print '(A)', classify(20)
  print '(A)', classify(5)
contains
  function classify(temperature) result(tier)
    integer, intent(in) :: temperature
    character(len=:), allocatable :: tier
    tier = (temperature >= 30 ? 'hot' : (temperature >= 15 ? 'mild' : 'cold'))
  end function classify
end program conditional_expressions
