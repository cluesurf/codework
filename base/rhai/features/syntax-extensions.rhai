// Grammar rule registered via Engine::register_custom_syntax:
// ["repeat", "$expr$", "times", "do", "$block$"]
let total = 0;

repeat 3 times do {
    total += 1;
}

print(total); // 3
