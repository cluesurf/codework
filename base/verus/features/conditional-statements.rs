use vstd::prelude::*;

verus! {

pub fn record_sign(n: i32, log: &mut Vec<&'static str>)
    ensures
        n > 0 ==> log@ == old(log)@.push("pos"),
        n == 0 ==> log@ == old(log)@.push("zero"),
        n < 0 ==> log@ == old(log)@.push("neg"),
{
    if n > 0 {
        log.push("pos");
    } else if n == 0 {
        log.push("zero");
    } else {
        log.push("neg");
    }
}

} // verus!

fn main() {
    let mut log = Vec::new();
    record_sign(4, &mut log);
    record_sign(0, &mut log);
    record_sign(-9, &mut log);
    assert_eq!(log, vec!["pos", "zero", "neg"]);
}
