import QtQuick

Row {
    component UserBadge: Rectangle {
        required property string name
        property bool active: true
        color: active ? "#10b981" : "#71717a"
        width: label.implicitWidth + 16
        height: 28
        radius: 6

        Text {
            id: label
            anchors.centerIn: parent
            text: name
        }
    }

    UserBadge { name: "Ada"; active: true }
}
