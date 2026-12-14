$version: "2.0"

namespace example.docs

@trait(selector: "structure")
structure summarizable {
    @required
    field: String
}

@summarizable(field: "headline")
structure Article {
    @required
    headline: String
    @required
    body: String
}
