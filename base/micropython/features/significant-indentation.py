def classify_sign(n):
    if n > 0:
        return "positive"
    elif n == 0:
        return "zero"
    else:
        return "negative"


for sample in (5, 0, -2):
    print(f"{sample} -> {classify_sign(sample)}")
