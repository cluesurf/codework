String connect(Map options) {
    String scheme = options.tls ? 'https' : 'http'
    return "${scheme}://${options.host}:${options.port}"
}

String url = connect(tls: true, port: 443, host: 'example.com')
assert url == 'https://example.com:443'
println url
