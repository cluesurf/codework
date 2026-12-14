trait ComparableItem[Self <: ComparableItem[Self]]:
  def compareTo(other: Self): Int

case class Version(major: Int, minor: Int) extends ComparableItem[Version]:
  def compareTo(other: Version): Int =
    if major != other.major then major.compare(other.major) else minor.compare(other.minor)

def maximum[T <: ComparableItem[T]](first: T, second: T): T =
  if first.compareTo(second) >= 0 then first else second

@main def run(): Unit =
  println(maximum(Version(1, 9), Version(2, 1)))
