struct JobPacket: Sendable {
    let id: Int
}

final class UnsafeCursor {
    var offset = 0
}

func runJob(_ packet: JobPacket) async -> Int {
    await Task { packet.id }.value
}

// Sending UnsafeCursor into Task fails Swift 6 strict concurrency checking.
let packet = JobPacket(id: 7)
print(packet.id)
