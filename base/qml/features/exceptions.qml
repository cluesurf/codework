import QtQuick

QtObject {
    function parsePositive(text: string): int {
        const n = parseInt(text, 10)
        if (isNaN(n) || n <= 0) {
            throw new Error("Expected positive integer")
        }
        return n
    }

    function safeParse(text: string): int {
        try {
            return parsePositive(text)
        } catch (err) {
            return 0
        }
    }
}
