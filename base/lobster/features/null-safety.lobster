// Optional string? requires checking presence before dereferencing
def find_city(code: string) -> string?:
    if code == "BKY":
        return "Berkeley"
    return nil

def city_or_unknown(code: string) -> string:
    let city = find_city(code)
    return if city: city else: "unknown"

assert city_or_unknown("BKY") == "Berkeley"
assert city_or_unknown("ZZZ") == "unknown"
