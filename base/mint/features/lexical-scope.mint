module LexicalDemo {
  fun run : Number {
    let base = 10
    let addBase = (x : Number) : Number { x + base }

    let caller = () : Number {
      let base = 100
      addBase(5)
    }

    caller()
  }
}
