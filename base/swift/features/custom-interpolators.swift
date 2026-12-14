struct CSVRow: ExpressibleByStringInterpolation {
    let text: String

    init(stringLiteral value: String) { self.text = value }
    init(stringInterpolation: StringInterpolation) { self.text = stringInterpolation.output }

    struct StringInterpolation: StringInterpolationProtocol {
        var output = ""
        init(literalCapacity: Int, interpolationCount: Int) { output.reserveCapacity(literalCapacity) }
        mutating func appendLiteral(_ literal: String) { output.append(literal) }

        mutating func appendInterpolation(_ value: String) {
            if value.contains(",") {
                output.append("\"\(value)\"")
            } else {
                output.append(value)
            }
        }

        mutating func appendInterpolation(_ value: Int) {
            output.append(String(value))
        }
    }
}

func csv(_ row: CSVRow) -> String { row.text }

let city = "Portland, OR"
let zip = 97201
print(csv("\(city),\(zip)"))
print(csv("\("Bend"),\(97701)"))
