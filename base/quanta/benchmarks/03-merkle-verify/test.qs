import { MerkleVerify } from "./code.qs";

contract MerkleVerifyTest {
  state {
    expected_root: bytes32;
    verified_leaf: bytes32;
  }

  genesis {
    let l0 = sha3_256("leaf-0");
    let l1 = sha3_256("leaf-1");
    let l2 = sha3_256("leaf-2");
    let l3 = sha3_256("leaf-3");
    let l4 = sha3_256("leaf-4");
    let l5 = sha3_256("leaf-5");
    let l6 = sha3_256("leaf-6");
    let l7 = sha3_256("leaf-7");
    let p0 = sha3_256(l0, l1);
    let p1 = sha3_256(l2, l3);
    let p2 = sha3_256(l4, l5);
    let p3 = sha3_256(l6, l7);
    let q0 = sha3_256(p0, p1);
    let q1 = sha3_256(p2, p3);
    expected_root = sha3_256(q0, q1);
    verified_leaf = l5;
  }

  entry test_depth3_valid_and_tamper()
    reads(expected_root, verified_leaf)
  {
    let l0 = sha3_256("leaf-0");
    let l1 = sha3_256("leaf-1");
    let l2 = sha3_256("leaf-2");
    let l3 = sha3_256("leaf-3");
    let l4 = sha3_256("leaf-4");
    let l5 = sha3_256("leaf-5");
    let l6 = sha3_256("leaf-6");
    let l7 = sha3_256("leaf-7");
    let p0 = sha3_256(l0, l1);
    let p1 = sha3_256(l2, l3);
    let p3 = sha3_256(l6, l7);
    let q0 = sha3_256(p0, p1);

    let step0 = sha3_256(l4, l5);
    let step1 = sha3_256(step0, p3);
    let computed = sha3_256(q0, step1);
    guard computed == expected_root;
    guard l5 == verified_leaf;

    let wrong_leaf = sha3_256(l4, l6);
    let wrong_step = sha3_256(wrong_leaf, p3);
    let wrong_root = sha3_256(q0, wrong_step);
    guard wrong_root != expected_root;

    let wrong_order = sha3_256(l5, l4);
    let wrong_order_root = sha3_256(q0, sha3_256(wrong_order, p3));
    guard wrong_order_root != expected_root;

    emit MerkleSuitePassed(expected_root, l5);
  }

  event MerkleSuitePassed(root: bytes32, leaf: bytes32);
}
