function add_ten_locally(integer amount)
    amount = amount + 10
    return amount
end function

integer price = 50
integer updated = add_ten_locally(price)
printf(1, "Returned=%d Caller=%d\n", {updated, price})
