let configured_zero = 0;
let missing_setting = ();

let timeout_a = configured_zero ?? 30;
let timeout_b = missing_setting ?? 30;

print(timeout_a); // 0
print(timeout_b); // 30
