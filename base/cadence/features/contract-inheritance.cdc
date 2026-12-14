access(all) struct interface Queue {
    access(all) var size: Int

    access(all) fun push(_ x: Int) {
        pre {
            x >= 0: "value must be non-negative"
        }
        post {
            self.size == before(self.size) + 1: "size must increase by 1"
        }
    }
}

access(all) struct ZeroQueue: Queue {
    access(all) var size: Int
    access(self) var items: [Int]

    init() {
        self.size = 0
        self.items = []
    }

    access(all) fun push(_ x: Int) {
        post {
            self.items[self.items.length - 1] == x: "pushed item must be at tail"
        }
        self.items.append(x)
        self.size += 1
    }
}

access(all) fun main(): Int {
    let queue = ZeroQueue()
    queue.push(0)
    queue.push(5)
    return queue.size
}
