module [inspect_pair]

inspect_pair : (I64, I64) -> (I64, (I64, I64))
inspect_pair = |pair|
    when pair is
        (x, y) as whole -> (x + y, whole)

expect inspect_pair((3, 7)) == (10, (3, 7))
expect inspect_pair((0, 5)) == (5, (0, 5))
