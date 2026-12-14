import QtQuick

QtObject {
    property var nickname: null

    function displayName(name): string {
        return name === null ? "guest" : String(name)
    }

    readonly property string shown: displayName(nickname) // "guest"
}
