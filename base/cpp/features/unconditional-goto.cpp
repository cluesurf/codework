#include <iostream>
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
    return status + "+cleaned";
}

int main() {
    std::cout << process(true, true) << ' ' << process(false, true) << '\n';
}
