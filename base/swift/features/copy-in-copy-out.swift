struct ScoreBox {
    private var stored = 6
    var setterCalls = 0
    var score: Int {
        get { stored }
        set {
            setterCalls += 1
            stored = newValue
        }
    }
}

func clampAndDouble(_ value: inout Int) {
    value = min(value, 10) * 2
}

var box = ScoreBox()
clampAndDouble(&box.score)
print(box.score, box.setterCalls)
