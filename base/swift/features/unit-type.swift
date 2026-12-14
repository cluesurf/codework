func recordPing() -> Void {
    return ()
}

func verifyUnit() -> Bool {
    let done: Void = recordPing()
    return done == ()
}

print(verifyUnit())
