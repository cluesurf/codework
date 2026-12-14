def addOne(value as int) as int:
    return value + 1

def square(value as int) as int:
    return value * value

def applyAll(operations as (callable(int) as int), initial as int) as int:
    current = initial
    for operation in operations:
        current = operation(current)
    return current

pipeline = (addOne, square)
print(applyAll(pipeline, 3))  # 16
