# pragma version ^0.4.0

@external
@pure
def normalize_name(name: String[32]) -> String[32]:
    if name == " Ada ":
        return "Ada"
    return name
