access(all) fun recordPing(): Void {
    return
}

access(all) fun verifyUnit(): Bool {
    let done: Void = recordPing()
    let expected: Void = recordPing()
    return done == expected && done.getType() == Type<Void>()
}

access(all) fun main(): Bool {
    return verifyUnit()
}
