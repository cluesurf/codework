#import "Basic";

display_name :: (nickname: *string) -> string {
    if nickname == null {
        return "guest";
    }
    return <<nickname;
}

main :: () {
    nickname: *string = null;
    ada := "Ada";
    print("% %\n", display_name(nickname), display_name(*ada));
}
