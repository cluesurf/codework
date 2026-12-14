import System

def parsePositive(text as string) as int:
    value = int.Parse(text)
    if value <= 0:
        raise ArgumentOutOfRangeException("text", "value must be positive")
    return value

def safePositive(text as string) as int:
    try:
        return parsePositive(text)
    except error as Exception:
        return 0

print(safePositive("12"))  # 12
print(safePositive("-4"))  # 0
