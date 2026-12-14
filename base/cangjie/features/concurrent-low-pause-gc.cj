import std.sync.{AtomicBool, AtomicInt64}

class Session {
    public Session(public let id: Int64) {}
}

main() {
    let ticks = AtomicInt64(0)
    let running = AtomicBool(true)
    let worker = spawn {
        while (running.load()) {
            ticks.fetchAdd(1)
        }
    }
    var lastId: Int64 = 0
    for (i in 0..100_000) {
        let session = Session(i)
        lastId = session.id
    }
    running.store(false)
    worker.get()
    println("lastId=${lastId}, workerTicks=${ticks.load()}")
}
