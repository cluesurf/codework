import QtQuick

QtObject {
    property int price: 10
    property int quantity: 3
    readonly property int total: price * quantity

    Component.onCompleted: {
        console.log(total) // 30
        quantity = 5
        console.log(total) // 50
    }
}
