comptime PORT = 8080


fn next_port(read port: Int) -> Int:
    # Reassigning `port = 9090` fails at compile time because `read` borrows immutably.
    return port + 1


fn main():
    # Reassigning `PORT = 9090` also fails at compile time.
    print(next_port(PORT))
