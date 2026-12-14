@propertyWrapper
struct Clamped {
    private var value: Int
    private let bounds: ClosedRange<Int>
    private(set) var projectedValue: Bool = false

    init(wrappedValue: Int, _ bounds: ClosedRange<Int>) {
        self.bounds = bounds
        self.value = min(max(wrappedValue, bounds.lowerBound), bounds.upperBound)
    }

    var wrappedValue: Int {
        get { value }
        set {
            let clamped = min(max(newValue, bounds.lowerBound), bounds.upperBound)
            projectedValue = clamped != newValue
            value = clamped
        }
    }
}

struct Volume { @Clamped(0...100) var level: Int = 50 }

var volume = Volume()
volume.level = 140
print(volume.level, volume.$level)
