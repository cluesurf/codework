fn main {
  let value = "42"
  let value = @strconv.parse_int(value) catch { _ => 0 }
  let value = value * 2
  println(value)
}
