# parse converts runtime source strings into Maple expressions evaluated dynamically.
first_result := eval(parse("6 * 7")):
second_result := eval(parse("10 + 5 * 2")):

print(first_result);  # 42
print(second_result); # 20
