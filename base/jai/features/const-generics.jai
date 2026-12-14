#import "Basic";

Fixed_Vec :: struct (T: Type, N: s64) {
    data: [N] T;
}

head :: (vector: Fixed_Vec($T, $N)) -> T #modify {
    return N > 0, "Fixed_Vec length must be greater than zero";
} {
    return vector.data[0];
}

main :: () {
    vector := Fixed_Vec(int, 3).{ data = int.[1, 2, 3] };
    print("length=% head=%\n", vector.data.count, head(vector));
}
