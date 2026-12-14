module error_value_module
  implicit none
  type :: calc_value
    integer :: number = 0
    logical :: div_zero = .false.
  end type calc_value

  interface operator(/)
    module procedure divide_calc
  end interface operator(/)
  interface operator(+)
    module procedure add_calc
  end interface operator(+)
contains
  type(calc_value) function divide_calc(left, right)
    type(calc_value), intent(in) :: left, right
    if (left%div_zero .or. right%div_zero .or. right%number == 0) then
      divide_calc = calc_value(0, .true.)
    else
      divide_calc = calc_value(left%number / right%number, .false.)
    end if
  end function divide_calc

  type(calc_value) function add_calc(left, right)
    type(calc_value), intent(in) :: left, right
    if (left%div_zero .or. right%div_zero) then
      add_calc = calc_value(0, .true.)
    else
      add_calc = calc_value(left%number + right%number, .false.)
    end if
  end function add_calc
end module error_value_module

program error_values
  use error_value_module
  implicit none
  call show_formula(5)
  call show_formula(0)
contains
  subroutine show_formula(divisor)
    integer, intent(in) :: divisor
    type(calc_value) :: outcome
    outcome = (calc_value(10) / calc_value(divisor)) + calc_value(5)
    if (outcome%div_zero) then
      print '(A)', '#DIV/0!'
    else
      print '(I0)', outcome%number
    end if
  end subroutine show_formula
end program error_values
