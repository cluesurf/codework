[indent=4]

def classify_sign (n : int) : string
    if n > 0
        return "positive"
    else if n < 0
        return "negative"
    else
        return "zero"

init
    print ("%s, %s, %s", classify_sign (5), classify_sign (0), classify_sign (-3))
