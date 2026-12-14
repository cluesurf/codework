import QtQuick

QtObject {
    function sumPair(a: int, b: int): int {
        const left = a + 1
        const right = b + 1
        return left + right
    }
}
