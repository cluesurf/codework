using concurrent

const class CounterActor : Actor {
  new make(ActorPool pool) : super(pool) {}

  Future increment(Int delta) { return send(delta) }
  Int current() { return send(0).get }

  override Obj? receive(Obj? message) {
    delta := (Int)message
    next := (Actor.locals["counter.value"] as Int ?: 0) + delta
    Actor.locals["counter.value"] = next
    return next
  }
}

class ActorIsolation {
  static Void main() {
    pool := ActorPool()
    counter := CounterActor(pool)
    first := counter.increment(3)
    second := counter.increment(4)
    first.get
    second.get
    echo(counter.current())
    pool.stop.join
  }
}
