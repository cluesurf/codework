stream data: Int = [10, 20, 30, 40];
stream mask: Bool = [true, false, true, false];

let sampled = data when mask;      // sub-clocked: [10, 30]
let rebuilt = current(sampled);    // base-rate hold: [10, 10, 30, 30]
// let bad = data + sampled;       // static clock mismatch error
