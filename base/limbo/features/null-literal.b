display_name(nickname: string): string {
    if (nickname == nil) {
        return "guest";
    }
    return nickname;
}

run(): string {
    nickname: string = nil;
    return display_name(nickname);
}
