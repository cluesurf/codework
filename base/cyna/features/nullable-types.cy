fn find_nick(id: i32): ?string {
    if id == 1 {
        return "ada";
    }
    return none;
}

fn nick_length(id: i32): i64 {
    const nick: ?string = find_nick(id);
    if nick == none {
        return 0;
    }
    return nick!.len();
}

const known_len: i64 = nick_length(1);
const missing_len: i64 = nick_length(9);
