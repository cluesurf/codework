contract MerkleVerify {
  state {
    owner: Q_Address;
    committed_root: bytes32;
    verified_count: u64 limits(0..=1000000);
  }

  genesis {
    owner = deployer;
    committed_root = deploy_params.root;
    verified_count = 0;
  }

  entry verify_inclusion(
    leaf: bytes32,
    sibling_0: bytes32,
    sibling_1: bytes32,
    sibling_2: bytes32,
    sibling_3: bytes32,
    index: u64
  )
    reads(committed_root)
    writes(verified_count)
  {
    let h0 = if (index & 1) == 0 {
      sha3_256(leaf, sibling_0)
    } else {
      sha3_256(sibling_0, leaf)
    };
    let h1 = if ((index >> 1) & 1) == 0 {
      sha3_256(h0, sibling_1)
    } else {
      sha3_256(sibling_1, h0)
    };
    let h2 = if ((index >> 2) & 1) == 0 {
      sha3_256(h1, sibling_2)
    } else {
      sha3_256(sibling_2, h1)
    };
    let computed_root = if ((index >> 3) & 1) == 0 {
      sha3_256(h2, sibling_3)
    } else {
      sha3_256(sibling_3, h2)
    };
    guard computed_root == committed_root;
    guard merkle_verify(committed_root, leaf, [sibling_0, sibling_1, sibling_2, sibling_3], index);
    verified_count = checked(verified_count + 1);
    emit InclusionVerified(leaf, index, computed_root);
  }

  entry rotate_root(order: RotateRootOrder signed by owner)
    reads(owner)
    writes(committed_root)
  {
    committed_root = order.next_root;
    emit RootRotated(committed_root);
  }

  event InclusionVerified(leaf: bytes32, index: u64, root: bytes32);
  event RootRotated(root: bytes32);
}
