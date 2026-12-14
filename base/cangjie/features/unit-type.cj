func recordPing(): Unit {
    return ()
}

func verifyUnit(): Bool {
    let done: Unit = recordPing()
    return done == ()
}

main() {
    println(verifyUnit())
}
