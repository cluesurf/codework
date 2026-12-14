using concurrent

class Threads {
  static Int threadedSum(Int[] left, Int[] right) {
    pool := ActorPool { maxThreads = 2 }
    leftSlot := AtomicInt(0)
    rightSlot := AtomicInt(0)
    sumInto := |AtomicInt slot -> Actor| {
      Actor(pool) |Int[] nums -> Int| {
        total := 0
        nums.each |n| { total += n }
        slot.val = total
        return total
      }
    }
    first := sumInto(leftSlot).send(left.toImmutable)
    second := sumInto(rightSlot).send(right.toImmutable)
    first.get
    second.get
    pool.stop.join
    return leftSlot.val + rightSlot.val
  }

  static Void main() {
    echo(threadedSum([1, 2, 3], [4, 5, 6]))
  }
}
