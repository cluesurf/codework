pragma ComponentBehavior: Bound
import QtQuick

// Ahead-of-time compiled into native C++ by qmlsc/qmltc with no runtime JIT
QtObject {
    function hello(): string {
        return "Hello, Ada!"
    }

    Component.onCompleted: console.log(hello())
}
