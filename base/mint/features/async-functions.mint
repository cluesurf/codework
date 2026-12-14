module AsyncGreeting {
  fun resolveName (name : String) : Promise(String) {
    Promise.resolve(name)
  }

  fun fetchGreeting (name : String) : Promise(String) {
    let resolved = await resolveName(name)
    "Hello, #{resolved}!"
  }
}
