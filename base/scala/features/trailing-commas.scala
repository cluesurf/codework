val colors = Vector(
  "red",
  "green",
  "blue",
)

def joinTwo(
  first: String,
  second: String,
): String = s"$first-$second"

@main def run(): Unit =
  println(colors.length)
  println(
    joinTwo(
      "red",
      "blue",
    )
  )
