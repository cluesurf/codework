fn eq3(left: Option<int>, right: Option<int>) -> bool3 {
    match (left, right) {
        (Some(a), Some(b)) => { return if a == b { True } else { False }; }
        _ => { return Unknown; }
    }
}

fn check_kleene() -> (bool3, bool3, bool3, [str]) {
    let eq_null: bool3 = eq3(None, None);
    let and_false: bool3 = Unknown && False;
    let or_true: bool3 = Unknown || True;
    let rows = [("Ada", Some(10)), ("Ben", None)];
    let mut matched: [str] = [];
    for row in rows {
        if !eq3(row.1, Some(10)) == True { matched.push(row.0); }
    }
    return (eq_null, and_false, or_true, matched);
}
