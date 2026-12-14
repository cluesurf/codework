// Format deterministically with: cyna fmt greet.cy
fn greet(name: string): string {
    return "Hello, " + name + "!";
}

fn main(): i32 {
    const line: string = greet("Ada");
    return if line == "Hello, Ada!" { 0 } else { 1 };
}
