module Ports {
  fun parsePort (text : String) : Result(String, Number) {
    case Number.fromString(text) {
      Maybe.Just(port) =>
        if (port >= 1 && port <= 65535) {
          Result.Ok(port)
        } else {
          Result.Err("port out of range")
        }

      Maybe.Nothing => Result.Err("not a number")
    }
  }
}
