// Target selection via #cfg compiles only the active backend branch.
#cfg(target="native")
fn platform_sep() -> String {
  "/"
}

#cfg(not(target="native"))
fn platform_sep() -> String {
  "\\"
}

fn main {
  println(platform_sep())
}
