def classify_sign(n):
    if n > 0:
        return "positive"
    elif n == 0:
        return "zero"
    else:
        return "negative"

print(classify_sign(5), classify_sign(0), classify_sign(-2))
