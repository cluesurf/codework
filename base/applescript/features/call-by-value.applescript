on addTenLocally(amount)
    set amount to amount + 10
    return amount
end addTenLocally

set price to 50
set updated to addTenLocally(price)
return {updated, price}
