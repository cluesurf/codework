#import "Basic";

Cache_Line_Counter :: struct {
    count: s64 #align 64;
}

main :: () {
    counter: Cache_Line_Counter #align 64;
    address := cast(u64) *counter;
    print("align=% mod64=%\n", align_of(Cache_Line_Counter), address % 64);
}
