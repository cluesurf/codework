#include <cstdio>

struct SaveResult {
    bool ok;
    int errorCode;
};

[[nodiscard]] __host__ __device__ SaveResult saveRecord(int id) {
    return {id > 0, id > 0 ? 0 : 1};
}

int main() {
    // saveRecord(1); // Emits compile-time -Wunused-result diagnostic
    SaveResult status = saveRecord(1);
    std::printf("ok=%d code=%d\n", status.ok, status.errorCode);
}
