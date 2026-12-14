fn consume(var text: String) -> Int:
    return len(text)


fn main():
    var owned_text = String("hello")
    var size = consume(owned_text^)
    print(size)
    # Reading `owned_text` after transferring ownership with `^` fails at compile time.
