fn halvings(var n: Int) -> Int:
    var count = 0
    while n > 1:
        n //= 2
        count += 1
    return count


fn main():
    print(halvings(16))
    print(halvings(1))
