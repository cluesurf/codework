// Lobster delimits blocks strictly by leading indentation
def classify_sign(n: int) -> string:
    if n > 0:
        return "positive"
    elif n == 0:
        return "zero"
    else:
        return "negative"

print(classify_sign(7))
print(classify_sign(0))
print(classify_sign(-4))
