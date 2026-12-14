fn lookup_https(): i32 {
    const ports: Map<string, i32> = {
        "http": 80,
        "https": 443,
        "ssh": 22,
    };
    return ports["https"];
}

fn main(): i32 {
    return if lookup_https() == 443 { 0 } else { 1 };
}
