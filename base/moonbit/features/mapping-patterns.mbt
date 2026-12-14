enum EventValue {
  Text(String)
  Num(Int)
}

fn handle(event : Map[String, EventValue]) -> Int {
  match event {
    { "type": Text("click"), "x": Num(x), .. } => x
    _ => -1
  }
}

fn main {
  let click : Map[String, EventValue] = { "type": Text("click"), "x": Num(42), "y": Num(9) }
  let hover : Map[String, EventValue] = { "type": Text("hover"), "x": Num(10) }
  println("\{handle(click)} \{handle(hover)}")
}
