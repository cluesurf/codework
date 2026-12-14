async fn resolve_name(name : String) -> String {
  name
}

async fn fetch_greeting(name : String) -> String {
  let resolved = resolve_name(name)
  "Hello, \{resolved}!"
}

async fn main {
  println(fetch_greeting("Ada"))
}
