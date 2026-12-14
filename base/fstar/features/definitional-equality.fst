module DefinitionalEquality

module L = FStar.List.Tot

let add_refl : equals (2 + 3) 5 = Refl

let append_refl : equals (L.append [1; 2] [3]) [1; 2; 3] = Refl
