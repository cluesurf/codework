#import "Basic";

main :: () {
    greeting := "Hello, \"world\"\n";
    assert(greeting.count == 15);
    print("length=% text=%", greeting.count, greeting);
}
