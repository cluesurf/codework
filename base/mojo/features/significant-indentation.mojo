fn classify_sign(n: Int) -> String:
    if n > 0:
        return "positive"
    elif n == 0:
        return "zero"
    else:
        return "negative"


fn main():
    print(classify_sign(5))
    print(classify_sign(0))
    print(classify_sign(-2))
