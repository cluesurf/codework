func resolveTimeout(timeout: ?Int64): Int64 {
    return timeout ?? 30
}

main() {
    println(resolveTimeout(None))
    println(resolveTimeout(Some(0)))
    println(resolveTimeout(Some(10)))
}
