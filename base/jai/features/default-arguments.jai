#import "Basic";

greet :: (name: string, punctuation := "!") -> string {
    return tprint("Hello, %%", name, punctuation);
}

main :: () {
    print("%\n", greet("Ada"));
    print("%\n", greet("Ada", "?"));
}
