type nat is (int x) where x >= 0

function halvings(nat n) -> (nat count):
    int current = n
    int steps = 0
    while current > 1 where steps >= 0 && current >= 0:
        current = current / 2
        steps = steps + 1
    return steps

public export method test():
    assume halvings(1) == 0
    assume halvings(8) == 3
