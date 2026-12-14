# InertForm:-Parse quotes 1 + 2 without simplifying it so its structure remains inspectable.
form := InertForm:-Parse("1 + 2"):
parts := [op(0, form), op(form)]:

print(parts);        # [%+, 1, 2]
print(nops(parts));  # 3
print(op(0, form));  # %+
print(InertForm:-Value(form)); # 3
