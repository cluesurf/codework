#include <iostream>
#include <utility>

struct FileHandle {
    int fd;

    explicit FileHandle(int descriptor) : fd(descriptor) {}
    FileHandle(const FileHandle&) = delete;
    FileHandle& operator=(const FileHandle&) = delete;
    FileHandle(FileHandle&& other) noexcept : fd(std::exchange(other.fd, -1)) {}
};

int close_handle(FileHandle handle) {
    return std::exchange(handle.fd, -1);
}

int main() {
    FileHandle handle1{3};
    FileHandle handle2 = std::move(handle1);
    std::cout << "closed fd=" << close_handle(std::move(handle2)) << '\n';
}
