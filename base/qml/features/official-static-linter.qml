import QtQuick

// Checked by qmllint for unused bindings and redundant boolean tests
QtObject {
    function check(flag: bool): bool {
        const temp = 5
        if (flag == true) {
            return true
        }
        return false
    }
}
