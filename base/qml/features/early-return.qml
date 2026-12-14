import QtQuick

QtObject {
    function firstEven(nums): int {
        for (const n of nums) {
            if (n % 2 === 0) {
                return n
            }
        }
        return -1
    }

    readonly property int found: firstEven([3, 7, 8, 10]) // 8
}
