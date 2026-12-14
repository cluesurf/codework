import QtQuick

QtObject {
    property real temp: 22
    readonly property string tier: temp >= 30 ? "hot" : (temp >= 15 ? "mild" : "cold")
}
