import QtQuick

// Compiled to portable .qmlc bytecode by qmlcachegen for the QV4 VM
QtObject {
    function hello(): string {
        return "Hello, Ada!"
    }

    Component.onCompleted: console.log(hello())
}
