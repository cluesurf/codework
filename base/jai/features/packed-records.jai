#import "Basic";

Header :: struct {
    tag: u8;
    id:  u32;
}

Packed_Header :: struct #no_padding #align 1 {
    tag: u8;
    id:  u32;
}

main :: () {
    print("Header=% Packed_Header=%\n", size_of(Header), size_of(Packed_Header));
}
