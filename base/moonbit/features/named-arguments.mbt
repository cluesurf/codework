fn connect(host~ : String, port~ : Int, tls~ : Bool) -> String {
  let scheme = if tls { "https" } else { "http" }
  "\{scheme}://\{host}:\{port}"
}

fn main {
  println(connect(tls=true, port=443, host="example.com"))
}
