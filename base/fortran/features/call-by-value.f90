program call_by_value
  implicit none
  integer :: price, updated
  price = 50
  updated = add_ten_locally(price)
  print '(I0,1X,I0)', updated, price
contains
  integer function add_ten_locally(amount)
    integer, value :: amount
    amount = amount + 10
    add_ten_locally = amount
  end function add_ten_locally
end program call_by_value
