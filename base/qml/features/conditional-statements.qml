import QtQuick

QtObject {
    function recordSign(n: int, log): void {
        if (n > 0) {
            log.push("pos")
        } else if (n === 0) {
            log.push("zero")
        } else {
            log.push("neg")
        }
    }
}
