def classify_sign(number):
    if number > 0:
        return "positive"
    elif number == 0:
        return "zero"
    else:
        return "negative"


assert classify_sign(5) == "positive"
assert classify_sign(0) == "zero"
assert classify_sign(-2) == "negative"
for sample in (5, 0, -2):
    print(f"{sample} -> {classify_sign(sample)}")
