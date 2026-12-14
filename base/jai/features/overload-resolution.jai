#import "Basic";

describe :: (value: int) -> string {
    return tprint("int: %", value);
}

describe :: (value: string) -> string {
    return tprint("text: %", value);
}

describe :: (first: int, second: int) -> string {
    return tprint("pair: %", first + second);
}

main :: () {
    print("%\n", describe(42));
    print("%\n", describe("hi"));
    print("%\n", describe(3, 4));
}
