// Manifest (vcpkg.json): {"name": "hello-demo", "version": "0.1.0"}
// Build with CMake + vcpkg: cmake -B build -DCMAKE_TOOLCHAIN_FILE=$VCPKG_ROOT/scripts/buildsystems/vcpkg.cmake && cmake --build build
#include <iostream>

int main() {
    std::cout << "hello-demo\n";
}
