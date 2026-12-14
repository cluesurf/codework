// Executed directly from source by `flow scripts execute source-interpretation.cdc`
// with no separate compile or link artifact written to disk.
access(all) fun main(): String {
    let greeting = "Hello, Ada!"
    log(greeting)
    return greeting
}
