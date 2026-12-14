import QtQuick

QtObject {
    function measureScopes(): var {
        const total = 10
        let innerTotal = 0
        {
            const total = 25
            innerTotal = total
        }
        return [innerTotal, total]
    }

    readonly property var pair: measureScopes() // [25, 10]
}
