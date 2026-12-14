import QtQuick
import NativeLib 1.0

Item {
    // Calls C++ Q_INVOKABLE wrapper around libc abs(int) exposed via QML_ELEMENT
    LibcBridge {
        id: libc
    }

    readonly property int fromNeg: libc.abs(-42) // 42
    readonly property int fromPos: libc.abs(17)  // 17
}
