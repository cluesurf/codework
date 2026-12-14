use vstd::prelude::*;

verus! {

pub fn resolve_port(port: Option<u16>) -> (resolved: u16)
    ensures
        match port {
            Some(p) => resolved == p,
            None => resolved == 80,
        },
{
    if let Some(value) = port {
        value
    } else {
        80
    }
}

} // verus!

pub fn format_port(port: Option<u16>) -> String {
    if let Some(value) = port {
        format!(":{value}")
    } else {
        String::from("default")
    }
}

fn main() {
    assert_eq!(format_port(Some(8080)), ":8080");
    assert_eq!(format_port(None), "default");
}
