final class CountingAllocator: @unchecked Sendable {
    var allocationCount = 0
    func allocate(_ name: String) -> String {
        allocationCount += 1
        return "tag:\(name)"
    }
}

enum Ambient {
    @TaskLocal static var allocator = CountingAllocator()
}

func allocateTag(_ name: String) -> String {
    Ambient.allocator.allocate(name)
}

let scoped = CountingAllocator()
let tagged = Ambient.$allocator.withValue(scoped) { allocateTag("alpha") }
let restored = allocateTag("beta")
print(tagged, scoped.allocationCount, restored, Ambient.allocator.allocationCount)
