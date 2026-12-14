# Booleans are distinct values (true/false); integers do not coerce implicitly to booleans.
is_ready := true:
has_error := false:

print(evalb(is_ready and not has_error)); # true
print(evalb(not is_ready or has_error));  # false
print(evalb(false or (3 > 5)));           # false
print(type(true, truefalse));             # true
print(type(1, truefalse));                # false
