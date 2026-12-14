func resolveName(_ name: String) async -> String {
    name
}

func fetchGreeting(_ name: String) async -> String {
    let resolved = await resolveName(name)
    return "Hello, \(resolved)!"
}
