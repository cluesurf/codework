fn main(): i32 {
    const port: i32 = 8080;
    const next_port: i32 = port + 1;
    // port = 9090; // compile error: cannot reassign immutable const binding
    return if next_port == 8081 { 0 } else { 1 };
}
