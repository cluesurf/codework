// Shared closure state in Rhai is reference-counted via Rc/Arc.
let drop_log = [];

fn tracked_buffer(label, log) {
    let refs = 1;
    #{
        label: label,
        retain: || { refs += 1; },
        release: || {
            refs -= 1;
            if refs == 0 { log.push(this.label); }
        },
    }
}

let first = tracked_buffer("alpha", drop_log);
let second = first;
first.retain();
first.release();
first = ();
second.release();
second = ();
print(drop_log); // ["alpha"]
