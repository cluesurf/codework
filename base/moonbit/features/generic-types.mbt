fn[T] first_or_default(items : Array[T], fallback : T) -> T {
  if items.length() > 0 {
    items[0]
  } else {
    fallback
  }
}

fn main {
  println(first_or_default([10, 20], 0))
  println(first_or_default(([] : Array[String]), "none"))
}
