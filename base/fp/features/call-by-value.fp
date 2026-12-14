# FP evaluates arguments strictly and passes immutable values without mutation
Def addTenLocally = + o [id, ~10]
Def price = ~50

# Returns <60, 50>: result is 60 while original price stays 50
[addTenLocally, id] : (price : <>)
