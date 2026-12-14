use vstd::prelude::*;

verus! {

#[cfg(windows)]
pub fn platform_sep() -> (sep: &'static str)
    ensures
        sep == "\\",
{
    "\\"
}

#[cfg(not(windows))]
pub fn platform_sep() -> (sep: &'static str)
    ensures
        sep == "/",
{
    "/"
}

} // verus!

fn main() {
    #[cfg(windows)]
    assert_eq!(platform_sep(), "\\");
    #[cfg(not(windows))]
    assert_eq!(platform_sep(), "/");
}
