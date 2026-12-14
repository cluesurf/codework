fn recordPing() {
    let ok = true;
    if ok { return; }
}

let done = recordPing();
print(type_of(done)); // ()
print(done == ());    // true
