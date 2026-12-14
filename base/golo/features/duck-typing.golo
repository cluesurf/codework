module demo.DuckTyping

struct Dog = { name }
struct Robot = { id }

augment Dog {
  function speak = |this| -> "woof"
}

augment Robot {
  function speak = |this| -> "beep"
}

function announce = |speaker| -> speaker: speak()

function main = |args| {
  println([announce(Dog("Rex")), announce(Robot(7))])
}
