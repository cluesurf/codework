# Maple's three-valued logic uses true, false, and FAIL for unknown truth values.
eq_unknown := is(undefined = undefined): # FAIL
and_false := FAIL and false:             # false
or_true := FAIL or true:                 # true

rows := [["Ada", 10], ["Ben", undefined]]:
filtered := select(row -> evalb(is(row[2] <> 10) = true), rows):

print([eq_unknown, and_false, or_true]); # [FAIL, false, true]
print(filtered);                         # []
