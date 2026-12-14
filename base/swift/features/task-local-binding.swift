enum RequestContext {
    @TaskLocal static var requestId = "none"
}

func runTaskLocalDemo() async {
    let child = await RequestContext.$requestId.withValue("req-42") {
        async let inherited = RequestContext.requestId
        return await inherited
    }
    let sibling = await Task.detached {
        RequestContext.requestId
    }.value
    print(child, sibling)
}
