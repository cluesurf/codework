def activeValue(): Int =
  /* Disabled fallback calculation:
     val legacy = /* inner note: 10 + */ 20
     legacy * 2
  */
  42

@main def run(): Unit =
  println(activeValue())
