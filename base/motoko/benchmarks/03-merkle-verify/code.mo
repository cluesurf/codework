module {
  public func hashPair(left : Nat64, right : Nat64) : Nat64 {
    var mixed : Nat64 = (left ^ 0x9e3779b97f4a7c15) *% 0xbf58476d1ce4e5b9;
    mixed := (mixed ^ right) *% 0x94d049bb133111eb;
    mixed ^ (mixed >> 31)
  };

  public func computeRoot(leaf : Nat64, proof : [Nat64], index : Nat) : Nat64 {
    var current : Nat64 = leaf;
    var cursor : Nat = index;
    var level : Nat = 0;
    while (level < proof.size()) {
      let sibling = proof[level];
      if ((cursor % 2) == 0) {
        current := hashPair(current, sibling);
      } else {
        current := hashPair(sibling, current);
      };
      cursor := cursor / 2;
      level += 1;
    };
    current
  };

  public func verify(expectedRoot : Nat64, leaf : Nat64, proof : [Nat64], index : Nat) : Bool {
    computeRoot(leaf, proof, index) == expectedRoot
  };
};
