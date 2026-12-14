type nat is (int x) where x >= 0

function sumUpTo(nat n) -> (int total)
ensures total == (n * (n - 1)) / 2:
    int i = 0
    int acc = 0
    while i < n
        where 0 <= i && i <= n
        where acc == (i * (i - 1)) / 2:
        acc = acc + i
        i = i + 1
    return acc
