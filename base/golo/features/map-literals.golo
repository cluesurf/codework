module demo.MapLiterals

function main = |args| {
  let ports = map[["http", 80], ["https", 443], ["ssh", 22]]
  println(ports: get("https"))
}
