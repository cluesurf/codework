# pragma version ^0.4.0


@internal
@pure
def _hash_pair(left: bytes32, right: bytes32) -> bytes32:
    return keccak256(concat(left, right))


@external
@pure
def hash_pair(left: bytes32, right: bytes32) -> bytes32:
    return self._hash_pair(left, right)


@external
@pure
def compute_root(leaf: bytes32, proof: DynArray[bytes32, 32], index: uint256) -> bytes32:
    current: bytes32 = leaf
    cursor: uint256 = index
    for sibling: bytes32 in proof:
        if (cursor & 1) == 0:
            current = self._hash_pair(current, sibling)
        else:
            current = self._hash_pair(sibling, current)
        cursor = cursor >> 1
    return current


@external
@pure
def verify(expected_root: bytes32, leaf: bytes32, proof: DynArray[bytes32, 32], index: uint256) -> bool:
    current: bytes32 = leaf
    cursor: uint256 = index
    for sibling: bytes32 in proof:
        if (cursor & 1) == 0:
            current = self._hash_pair(current, sibling)
        else:
            current = self._hash_pair(sibling, current)
        cursor = cursor >> 1
    return current == expected_root
