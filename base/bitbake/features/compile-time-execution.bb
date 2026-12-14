# Immediate := expansion evaluates factorial(6) during recipe parse time
def factorial(n):
    result = 1
    for i in range(2, n + 1):
        result *= i
    return result

FACT_6 := "${@factorial(6)}"

do_compile() {
    mkdir -p "${B}"
    printf '#define FACT_6 %s\n' "${FACT_6}" > "${B}/fact_table.h"
}
addtask compile
