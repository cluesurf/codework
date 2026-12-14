// Gleam omits inactive `@target` declarations before code generation.

@target(erlang)
type OsFamily {
  Unix
  Win32
}

@target(erlang)
type OsName

@target(erlang)
@external(erlang, "os", "type")
fn os_type() -> #(OsFamily, OsName)

@target(erlang)
pub fn platform_sep() -> String {
  case os_type().0 {
    Win32 -> "\\"
    Unix -> "/"
  }
}

@target(javascript)
pub fn platform_sep() -> String {
  "/"
}
