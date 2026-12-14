package main

import "core:fmt"

Fixed_Vec :: struct($T: typeid, $N: int) {
	data: [N]T,
}

head :: proc(vec: Fixed_Vec($T, $N)) -> T where N > 0 {
	return vec.data[0]
}

main :: proc() {
	vec := Fixed_Vec(int, 3){data = {1, 2, 3}}
	fmt.println("len:", len(vec.data), "head:", head(vec))
}
