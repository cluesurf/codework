import re

ISO_DATE = re.compile(r"(\d{4})-(\d{2})-(\d{2})")


def reformat(date_text: str) -> str:
    match = ISO_DATE.fullmatch(date_text)
    if match is None:
        raise ValueError(f"invalid ISO date: {date_text}")
    year, month, day = match.groups()
    return f"{month}/{day}/{year}"


print(reformat("2026-12-13"))
print(reformat("1999-01-05"))
