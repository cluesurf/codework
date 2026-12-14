from decimal import Decimal, localcontext

with localcontext() as context:
    context.prec = 50
    quotient = Decimal(1) / Decimal(7)
    root_two = Decimal(2).sqrt()

print(quotient)
print(root_two)
