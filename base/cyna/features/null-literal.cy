fn display_name(nickname: ?string): string {
    if nickname == none {
        return "guest";
    }
    return nickname!;
}

fn main(): i32 {
    const nickname: ?string = none;
    const shown: string = display_name(nickname);
    return if shown == "guest" { 0 } else { 1 };
}
