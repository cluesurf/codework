// Enforced by Engine::set_max_operations(1_000) before execution runs.
fn sum_header(header) {
    let limit = if header.len() < 8 { header.len() } else { 8 };
    let total = 0;
    for i in 0..limit {
        total += header[i];
    }
    total
}

let accepted = sum_header([4, 0, 12, 8, 1, 2, 3, 4]);
let rejected = try {
    let x = 1;
    while x != 0 { x += 1; }
} catch (err) {
    `bounded stop: ${err}`
};
print(`${accepted} | ${rejected}`);
