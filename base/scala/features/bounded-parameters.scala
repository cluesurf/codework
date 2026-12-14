def largest[T: Ordering](first: T, second: T): T =
  if summon[Ordering[T]].gteq(first, second) then first else second

case class Token()

@main def run(): Unit =
  println(largest(7, 12))
  println(largest("apple", "pear"))
  // Compile error: No given instance of type Ordering[Token]
  // largest(Token(), Token())
