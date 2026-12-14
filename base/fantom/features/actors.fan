using concurrent

enum class CounterMsg { inc, get }

const class CounterActor : Actor {
  new make(ActorPool pool) : super(pool) {}

  override Obj? receive(Obj? message) {
    count := Actor.locals["count"] as Int ?: 0
    if (message == CounterMsg.inc) {
      count += 1
      Actor.locals["count"] = count
    }
    return count
  }
}

class Actors {
  static Void main() {
    pool := ActorPool()
    counter := CounterActor(pool)
    counter.send(CounterMsg.inc)
    counter.send(CounterMsg.inc)
    echo(counter.send(CounterMsg.get).get)
    pool.stop.join
  }
}
