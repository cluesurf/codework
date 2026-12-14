fn String::shout(self : String) -> String {
  self.to_upper() + "!"
}

fn main {
  println("hello".shout())
  println(String::shout("hello"))
}
