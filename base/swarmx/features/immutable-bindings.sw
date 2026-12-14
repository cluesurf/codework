module config

test "immutable binding rejects reassignment" {
    let port = 8080
    let nextPort = port + 1
    // port = 9090 // compile error: cannot reassign immutable binding `port`
    assert port == 8080
    assert nextPort == 8081
}
