#import "Basic";

pair_of :: ($T: Type) -> Type {
    Pair :: struct {
        first:  T;
        second: T;
    }
    return Pair;
}

Int_Pair  :: #run pair_of(s32);
Bool_Pair :: #run pair_of(bool);

main :: () {
    numbers := Int_Pair.{ first = 4, second = 9 };
    flags   := Bool_Pair.{ first = true, second = false };
    print("% %\n", numbers.first + numbers.second, flags.first);
}
