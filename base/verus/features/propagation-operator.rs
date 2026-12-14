use vstd::prelude::*;

verus! {

pub fn sum_results(
    first: Result<u16, &'static str>,
    second: Result<u16, &'static str>,
) -> (result: Result<u32, &'static str>)
    ensures
        match (first, second) {
            (Ok(a), Ok(b)) => result == Ok::<u32, &'static str>((a as u32) + (b as u32)),
            (Err(e), _) => result == Err::<u32, &'static str>(e),
            (Ok(_), Err(e)) => result == Err::<u32, &'static str>(e),
        },
{
    let a = first?;
    let b = second?;
    Ok((a as u32) + (b as u32))
}

} // verus!

fn parse_port(raw: &str) -> Result<u16, &'static str> {
    raw.parse::<u16>().map_err(|_| "invalid port")
}

pub fn sum_ports(first: &str, second: &str) -> Result<u32, &'static str> {
    sum_results(parse_port(first), parse_port(second))
}

fn main() {
    assert_eq!(sum_ports("8000", "80"), Ok(8080));
    assert_eq!(sum_ports("bad", "80"), Err("invalid port"));
}
