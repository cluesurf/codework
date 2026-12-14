struct FileHandle: ~Copyable {
    let fd: Int

    consuming func close() {
        print("closed fd \(fd)")
    }
}

let handle1 = FileHandle(fd: 3)
let handle2 = consume handle1
handle2.close()
// handle1.close() fails compilation with a use-after-consume error.
