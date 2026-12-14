def classifySign(number as int) as string:
    if number > 0:
        return "positive"
    elif number == 0:
        return "zero"
    else:
        return "negative"

print(classifySign(5))   # positive
print(classifySign(0))   # zero
print(classifySign(-2))  # negative
