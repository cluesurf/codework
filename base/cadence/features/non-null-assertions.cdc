access(all) fun requireUpper(_ text: String?): String {
    let unwrapped: String = text!
    return unwrapped.toUpper()
}

access(all) fun main(): String {
    // Calling requireUpper(nil) aborts with a runtime force-unwrap panic.
    return requireUpper("ada")
}
