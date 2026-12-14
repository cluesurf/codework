class SecretCounter:
  private var count: Int = 0
  def next(): Int =
    count += 1
    count

@main def run(): Unit =
  val counter = SecretCounter()
  println(counter.next())
  println(counter.next())
  // Compile error: variable count cannot be accessed as a member of SecretCounter
  // println(counter.count)
