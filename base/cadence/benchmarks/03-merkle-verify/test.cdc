import Test

access(all) let blockchain = Test.newEmulatorBlockchain()

access(all) fun testMerkleVerification() {
    let err = blockchain.deployContract(
        name: "MerkleVerify",
        path: "code.cdc",
        arguments: []
    )
    Test.expect(err, Test.beNil())

    let script = "import MerkleVerify from 0x0000000000000007\n"
        .concat("access(all) fun main(): [Bool] {\n")
        .concat("  let l0 = HashAlgorithm.SHA3_256.hash(\"leaf0\".utf8)\n")
        .concat("  let l1 = HashAlgorithm.SHA3_256.hash(\"leaf1\".utf8)\n")
        .concat("  let l2 = HashAlgorithm.SHA3_256.hash(\"leaf2\".utf8)\n")
        .concat("  let l3 = HashAlgorithm.SHA3_256.hash(\"leaf3\".utf8)\n")
        .concat("  let left = MerkleVerify.hashPair(left: l0, right: l1)\n")
        .concat("  let right = MerkleVerify.hashPair(left: l2, right: l3)\n")
        .concat("  let root = MerkleVerify.hashPair(left: left, right: right)\n")
        .concat("  let valid = MerkleVerify.verify(expectedRoot: root, leaf: l2, proof: [l3, left], index: 2)\n")
        .concat("  let invalid = MerkleVerify.verify(expectedRoot: root, leaf: l1, proof: [l3, left], index: 2)\n")
        .concat("  return [valid, invalid]\n")
        .concat("}")

    let result = blockchain.executeScript(script, [])
    Test.expect(result, Test.beSucceeded())
    let outcomes = result.returnValue! as! [Bool]
    Test.assertEqual(true, outcomes[0])
    Test.assertEqual(false, outcomes[1])
}
