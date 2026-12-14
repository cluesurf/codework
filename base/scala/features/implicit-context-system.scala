trait Allocator:
  def allocate(name: String): String

class CountingAllocator extends Allocator:
  var count = 0
  def allocate(name: String): String =
    count += 1
    s"counted:$name"

def allocateTag(name: String)(using allocator: Allocator): String =
  allocator.allocate(name)

@main def run(): Unit =
  given Allocator = name => s"ambient:$name"
  val counted = new CountingAllocator
  val inside =
    given Allocator = counted
    allocateTag("alpha")
  val outside = allocateTag("beta")
  println(s"$inside (count=${counted.count}), $outside")
