fn find_nick(id : Int) -> String? {
  if id == 1 {
    Some("ada")
  } else {
    None
  }
}

fn nick_length(id : Int) -> Int {
  match find_nick(id) {
    Some(name) => name.length()
    None => 0
  }
}

fn main {
  println("\{nick_length(1)} \{nick_length(9)}")
}
