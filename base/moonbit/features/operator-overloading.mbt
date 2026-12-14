struct Vec2 {
  x : Int
  y : Int
} derive(Eq, Show)

impl Add for Vec2 with add(self, other) {
  { x: self.x + other.x, y: self.y + other.y }
}

fn main {
  let sum = Vec2::{ x: 1, y: 2 } + Vec2::{ x: 3, y: 4 }
  println(sum)
}
