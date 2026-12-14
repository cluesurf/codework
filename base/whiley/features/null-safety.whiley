type string is int[]

function findCity(string code) -> (string|null):
    if code == "BKY":
        return "Berkeley"
    return null

function resolveCity(string code) -> (string):
    string|null city = findCity(code)
    if city is null:
        return "unknown"
    return city

public export method test():
    assume resolveCity("BKY") == "Berkeley"
    assume resolveCity("ZZZ") == "unknown"
