program static_typing
  implicit none
  print '(I0)', line_total(15, 3)
  ! print '(I0)', line_total('15', 3)  ! compile-time type mismatch error
contains
  integer function line_total(unit_price, quantity)
    integer, intent(in) :: unit_price, quantity
    line_total = unit_price * quantity
  end function line_total
end program static_typing
