import QtQuick

QtObject {
    property bool isReady: true
    property bool hasError: false
    readonly property bool canRun: isReady && !hasError
    readonly property bool hasProblem: !isReady || hasError
    readonly property bool strictTypeCheck: typeof isReady === "boolean"
}
