from stats import min, max;

fn main() {
    print(min(3, 7));
    print(max(3, 7));
    // Unimported symbols from stats remain out of scope:
    // print(abs(-3)); // compile-time unbound-name error
}
