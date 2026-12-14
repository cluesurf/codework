#import "Basic";

platform_sep :: () -> string {
    #if OS == .WINDOWS {
        return "\\";
    } else {
        return "/";
    }
}

main :: () {
    print("%\n", platform_sep());
}
