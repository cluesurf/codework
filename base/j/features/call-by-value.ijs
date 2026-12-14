NB. Arguments are passed by value; rebinding y locally never alters the caller.
add_ten_locally =: 3 : 0
  amount =. y
  amount =. amount + 10
  amount
)

price =: 50
raised =: add_ten_locally price
zero_raised =: add_ten_locally 0
ok =: (raised = 60) *. (price = 50) *. (zero_raised = 10)
