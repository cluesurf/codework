import QtQuick

QtObject {
    readonly property string address: `Line 1
Line 2`
    readonly property bool hasLineBreak: address.includes("\n")
}
