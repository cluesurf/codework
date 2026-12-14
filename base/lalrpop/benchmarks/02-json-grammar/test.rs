pub mod ast {
    #[derive(Debug, PartialEq)]
    pub enum JsonValue {
        Object(Vec<(String, JsonValue)>),
        Array(Vec<JsonValue>),
        String(String),
        Number(f64),
        Bool(bool),
        Null,
    }
}

mod code;

fn main() {
    let parser = code::DocumentParser::new();

    let valid_cases = [
        "{}",
        "[]",
        "\"hello\\n\\u0041\"",
        "{\"language\":\"rust\",\"version\":1,\"passed\":true,\"error\":null,\"timings\":[12.5,-0.25e+2,0]}",
    ];
    let invalid_cases = [
        "{\"a\": 1,}",
        "{a: 1}",
        "[01]",
        "\"\\x41\"",
        "[1, 2",
        "true false",
    ];

    for sample in valid_cases {
        if let Err(error) = parser.parse(sample) {
            eprintln!("expected valid parse for [{sample}]: {error}");
            std::process::exit(1);
        }
    }
    for sample in invalid_cases {
        if let Ok(ast) = parser.parse(sample) {
            eprintln!("expected invalid parse for [{sample}], got: {ast:?}");
            std::process::exit(1);
        }
    }

    println!(
        "status=pass parser=lalrpop valid={} invalid={}",
        valid_cases.len(),
        invalid_cases.len()
    );
}
