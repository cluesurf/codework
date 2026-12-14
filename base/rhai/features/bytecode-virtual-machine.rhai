// Compiled via Engine::compile into an immutable AST and run on the Rhai VM.
fn hello(name) {
    `Hello, ${name}!`
}

let message = hello("Ada");
print(message);
