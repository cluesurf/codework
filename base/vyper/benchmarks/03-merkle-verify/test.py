from pathlib import Path
import boa

CONTRACT_PATH = Path(__file__).parent / "code.vy"


def test_merkle_inclusion_and_tamper_rejection():
    verifier = boa.load(str(CONTRACT_PATH))
    leaf_0 = bytes.fromhex("11" * 32)
    leaf_1 = bytes.fromhex("22" * 32)
    leaf_2 = bytes.fromhex("33" * 32)
    leaf_3 = bytes.fromhex("44" * 32)

    left_branch = verifier.hash_pair(leaf_0, leaf_1)
    right_branch = verifier.hash_pair(leaf_2, leaf_3)
    expected_root = verifier.hash_pair(left_branch, right_branch)

    assert verifier.verify(expected_root, leaf_2, [leaf_3, left_branch], 2) is True
    assert verifier.verify(expected_root, leaf_2, [leaf_3, left_branch], 3) is False
    assert verifier.verify(expected_root, leaf_1, [leaf_3, left_branch], 2) is False
