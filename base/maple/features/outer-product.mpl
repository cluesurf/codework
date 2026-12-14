# ArrayTools:-GeneralOuterProduct applies any binary operator across all index pairs.
mul_table := ArrayTools:-GeneralOuterProduct(Vector([1, 2, 3]), Vector([10, 20, 30]), `*`):
add_table := ArrayTools:-GeneralOuterProduct(Vector([1, 2]), Vector([10, 20]), `+`):

print(mul_table); # [[10, 20, 30], [20, 40, 60], [30, 60, 90]]
print(add_table); # [[11, 21], [12, 22]]
