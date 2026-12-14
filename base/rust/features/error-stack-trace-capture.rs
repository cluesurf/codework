#[derive(Debug)]
struct TraceError {
    kind: &'static str,
    trace: Vec<&'static str>,
}

fn parse_digit(raw: &str) -> Result<u32, TraceError> {
    raw.parse::<u32>().map_err(|_| TraceError { kind: "InvalidDigit", trace: vec!["parse_digit"] })
}

fn parse_port(raw: &str) -> Result<u32, TraceError> {
    parse_digit(raw).map_err(|mut e| { e.trace.push("parse_port"); e })
}

fn load_port(raw: &str) -> Result<u32, TraceError> {
    parse_port(raw).map_err(|mut e| { e.trace.push("load_port"); e })
}

fn main() {
    println!("{:?} {:?}", load_port("8"), load_port("x"));
}
