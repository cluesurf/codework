type string is int[]

function findNick(int id) -> (string|null):
    if id == 1:
        return "ada"
    return null

function nickLength(int id) -> (int r)
ensures r >= 0:
    string|null nick = findNick(id)
    if nick is null:
        return 0
    return |nick|

public export method test():
    assume nickLength(1) == 3
    assume nickLength(9) == 0
