program custom_lower_bounds
  implicit none
  print '(I0)', sum_extremes()
contains
  integer function sum_extremes()
    integer :: temperatures(-2:2)
    temperatures = [-10, -5, 0, 5, 10]
    sum_extremes = temperatures(-2) + temperatures(2)
  end function sum_extremes
end program custom_lower_bounds
