import QtQuick

QtObject {
    readonly property string greeting: "Hello, \"world\"\n"
    readonly property bool endsWithLineFeed: greeting.endsWith("\n")
    readonly property int charCount: greeting.length
}
