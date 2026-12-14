# Scalar arguments are passed by value; modifying a local copy leaves the caller intact.
AddTenLocally := proc(amount::integer)
    local local_amount;
    local_amount := amount;
    local_amount := local_amount + 10;
    return local_amount;
end proc:

price := 50:
updated := AddTenLocally(price):
print([updated, price]); # [60, 50]
