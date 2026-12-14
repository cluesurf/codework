def lineTotal(unitPrice as int, quantity as int) as int:
    return unitPrice * quantity

total as int = lineTotal(15, 3)
print(total)  # 45
# lineTotal("15", 3)  # compile error: incompatible argument type string for int
