def concat(*parts: str) -> str:
    result = ""
    for part in parts:
        result = result + part
    return result


first = "Ada"
last = "Lovelace"
full_name = first + " " + last

print(full_name)
print(concat("Ada", " ", "Lovelace"))
print(concat("v", "2"))
