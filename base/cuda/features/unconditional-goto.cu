#include <cstdio>
#include <string>

std::string process(bool ok1, bool ok2) {
    std::string status = "ok";
    if (!ok1) {
        status = "err1";
        goto cleanup;
    }
    if (!ok2) {
        status = "err2";
        goto cleanup;
    }
cleanup:
    status += "+cleaned";
    return status;
}

int main() {
    std::printf("%s | %s\n", process(true, true).c_str(), process(false, true).c_str());
}
