# pragma version ^0.4.0

@internal
@pure
def find_city(code: String[3]) -> (bool, String[16]):
    if code == "BKY":
        return True, "Berkeley"
    return False, ""

@external
@pure
def resolve_city(code: String[3]) -> String[16]:
    found: bool = False
    city: String[16] = ""
    found, city = self.find_city(code)
    if found:
        return city
    return "unknown"
