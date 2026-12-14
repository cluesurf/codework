integer function lineTotal(unitPrice, quantity)
integer unitPrice, quantity
return(unitPrice * quantity)
end

program demo
integer lineTotal
write(*, *) lineTotal(15, 3)
end
