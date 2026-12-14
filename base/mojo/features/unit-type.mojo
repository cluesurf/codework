fn record_ping() -> None:
    return None


fn verify_unit() -> Bool:
    var done: NoneType = record_ping()
    return done is None


fn main():
    print(verify_unit())
