class val Token

primitive Ordering
  fun largest[T: Comparable[T] val](first: T, second: T): T =>
    if first >= second then
      first
    else
      second
    end

actor Main
  new create(env: Env) =>
    env.out.print(Ordering.largest[I64](7, 12).string())      // 12
    env.out.print(Ordering.largest[String]("apple", "pear"))  // pear
    // Ordering.largest[Token](Token, Token) // compile error: Token is not Comparable
