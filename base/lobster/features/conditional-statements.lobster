// Multi-branch if / elif / else statement appending one sign label
def record_sign(n: int, log: [string]):
    if n > 0:
        log.push("pos")
    elif n == 0:
        log.push("zero")
    else:
        log.push("neg")

let log: [string] = []
record_sign(5, log)
record_sign(0, log)
record_sign(-2, log)
print(log)
