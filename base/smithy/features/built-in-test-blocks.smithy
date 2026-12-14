$version: "2.0"

namespace example.math

use smithy.test#httpRequestTests

@http(method: "POST", uri: "/add")
@httpRequestTests([
    {
        id: "AddTwoAndThree"
        protocol: "aws.protocols#restJson1"
        method: "POST"
        uri: "/add"
        body: "{\"a\":2,\"b\":3}"
        params: { a: 2, b: 3 }
    }
])
operation Add {
    input := { @required a: Integer, @required b: Integer }
    output := { @required sum: Integer }
}
