import System.Globalization

# Boo uses System.Decimal for exact base-10 arithmetic (suffix 'm' is TimeSpan minutes).
left = decimal.Parse("0.1", CultureInfo.InvariantCulture)
right = decimal.Parse("0.2", CultureInfo.InvariantCulture)
expected = decimal.Parse("0.3", CultureInfo.InvariantCulture)

exactMatch = (left + right == expected)
unitPrice = decimal.Parse("19.99", CultureInfo.InvariantCulture)
totalPrice = unitPrice * 3

print("0.1 + 0.2 == 0.3 -> $(exactMatch)")  # True
print("19.99 * 3 -> $(totalPrice)")         # 59.97
