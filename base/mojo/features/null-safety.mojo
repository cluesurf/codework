from std.collections import Optional


fn find_city(code: String) -> Optional[String]:
    if code == "BKY":
        return Optional(String("Berkeley"))
    return None


fn city_or_unknown(code: String) -> String:
    return find_city(code).or_else("unknown")


fn main():
    print(city_or_unknown("BKY"))
    print(city_or_unknown("ZZZ"))
