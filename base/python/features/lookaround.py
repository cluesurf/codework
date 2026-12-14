import re

USD_AMOUNT = re.compile(r"(?<=\$)\d+(?= USD)")


def extract(text: str) -> list[str]:
    return USD_AMOUNT.findall(text)


print(extract("price $45 USD or €30 EUR"))
print(extract("price $45 CAD"))
