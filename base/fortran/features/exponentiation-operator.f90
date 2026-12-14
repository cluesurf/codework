program exponentiation_operator
  implicit none
  integer :: right_assoc, negated_power, fourth_power

  right_assoc = 2 ** 3 ** 2
  negated_power = -2 ** 2
  fourth_power = 3 ** 4

  print '(I0,1X,I0,1X,I0)', right_assoc, negated_power, fourth_power
end program exponentiation_operator
