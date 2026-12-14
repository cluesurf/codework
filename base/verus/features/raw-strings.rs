use vstd::prelude::*;

verus! {

pub fn windows_path() -> (path: &'static str)
    ensures
        path@ == "C:\\users\\ada\\notes.txt"@,
{
    let raw_path = r"C:\users\ada\notes.txt";
    raw_path
}

} // verus!

fn main() {
    assert_eq!(windows_path(), "C:\\users\\ada\\notes.txt");
}
