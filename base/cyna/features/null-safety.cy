fn find_city(code: string): ?string {
    if code == "BKY" {
        return "Berkeley";
    }
    return none;
}

fn resolve_city(code: string): string {
    const found: ?string = find_city(code);
    return found ?? "unknown";
}

const known: string = resolve_city("BKY");
const missing: string = resolve_city("ZZZ");
