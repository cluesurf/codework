#import "Basic";

main :: () {
    scratch: [4] u8 = ---;
    scratch[0] = 1;
    scratch[1] = 2;
    scratch[2] = 3;
    scratch[3] = 4;

    total := 0;
    for scratch total += it;
    print("%\n", total);
}
