use vstd::prelude::*;

verus! {

pub fn http_label(code: u16) -> (label: &'static str)
    ensures
        code == 200 ==> label == "ok",
        code == 404 ==> label == "not_found",
        code == 500 ==> label == "server_error",
        (code != 200 && code != 404 && code != 500) ==> label == "other",
{
    match code {
        200 => "ok",
        404 => "not_found",
        500 => "server_error",
        _ => "other",
    }
}

} // verus!

fn main() {
    assert_eq!(http_label(200), "ok");
    assert_eq!(http_label(404), "not_found");
    assert_eq!(http_label(418), "other");
}
