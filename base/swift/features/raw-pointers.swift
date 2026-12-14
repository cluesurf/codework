var count = 10

withUnsafeMutablePointer(to: &count) { pointer in
    pointer.pointee = 25
}

print(count)
