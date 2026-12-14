import QtQuick

QtObject {
    function updateScore(): int {
        let score = 10
        score = score + 15
        score = 40
        return score
    }

    readonly property int finalScore: updateScore() // 40
}
