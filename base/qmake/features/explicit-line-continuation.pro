# Trailing backslashes join three physical lines into one logical statement
total = $$num_add(10, \
    $$num_add(20, \
    30))

message(total = $$total)
