@fieldwise_init
struct FileHandle(Movable):
    var fd: Int


fn close_handle(var handle: FileHandle):
    print(t"closed fd {handle.fd}")


fn main():
    var handle1 = FileHandle(3)
    var handle2 = handle1^
    close_handle(handle2^)
    # close_handle(handle1^) fails at compile time because handle1 was moved.
