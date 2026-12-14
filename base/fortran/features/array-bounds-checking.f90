! Enable runtime bounds traps: gfortran -fcheck=bounds array-bounds-checking.f90
program array_bounds_checking
  implicit none
  integer :: numbers(0:2) = [10, 20, 30]

  print '(I0)', read_at(numbers, 2)
  ! print '(I0)', read_at(numbers, 5)  ! runtime bounds error under -fcheck=bounds
contains
  integer function read_at(items, index)
    integer, intent(in) :: items(0:)
    integer, intent(in) :: index
    read_at = items(index)
  end function read_at
end program array_bounds_checking
