fn in_range(score: Int) -> Bool:
    return 0 < score <= 100


fn main():
    print(in_range(50))
    print(in_range(0))
    print(in_range(100))
