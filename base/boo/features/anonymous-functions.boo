def makeAdder(step as int) as callable(int) as int:
    return { value as int | value + step }

addFive = makeAdder(5)
print(addFive(7))        # 12
print(makeAdder(10)(3))  # 13
