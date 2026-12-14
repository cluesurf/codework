to-report compute-net-total [ gross-amount discount-amount ]
  report gross-amount - discount-amount
end

to-report demo-net-total
  report compute-net-total 100 15
end
