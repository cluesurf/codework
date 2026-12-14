GET "libhdr"

LET addTenLocally(amount) = VALOF {
    amount := amount + 10
    RESULTIS amount
}

LET start() = VALOF {
    LET price = 50
    LET updated = addTenLocally(price)
    writef("updated=%n price=%n*n", updated, price)
    RESULTIS 0
}
