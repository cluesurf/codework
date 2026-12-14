#include <cstdio>
#include <utility>

struct FileHandle {
    int fd;

    explicit FileHandle(int descriptor) : fd(descriptor) {}
    FileHandle(const FileHandle&) = delete;
    FileHandle& operator=(const FileHandle&) = delete;

    FileHandle(FileHandle&& other) noexcept : fd(other.fd) {
        other.fd = -1;
    }

    int closeHandle() {
        int closed = fd;
        fd = -1;
        return closed;
    }
};

int main() {
    FileHandle handle1{3};
    FileHandle handle2 = std::move(handle1);
    // FileHandle copy = handle2; // Compile error: copy constructor is deleted
    std::printf("closed=%d movedFrom=%d\n", handle2.closeHandle(), handle1.fd);
}
