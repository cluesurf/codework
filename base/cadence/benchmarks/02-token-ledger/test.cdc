import Test

access(all) let blockchain = Test.newEmulatorBlockchain()

access(all) fun testMintAndTransfer() {
    let owner: Address = 0x01
    let alice: Address = 0x02
    let bob: Address = 0x03

    let err = blockchain.deployContract(
        name: "TokenLedger",
        path: "code.cdc",
        arguments: [owner]
    )
    Test.expect(err, Test.beNil())

    let script = "import TokenLedger from 0x0000000000000007\n"
        .concat("access(all) fun main(owner: Address, alice: Address, bob: Address): [UInt64] {\n")
        .concat("  TokenLedger.mint(caller: owner, recipient: alice, amount: 1000)\n")
        .concat("  let ok = TokenLedger.transfer(sender: alice, recipient: bob, amount: 350)\n")
        .concat("  assert(ok)\n")
        .concat("  return [TokenLedger.balanceOf(account: alice), TokenLedger.balanceOf(account: bob), TokenLedger.totalSupply]\n")
        .concat("}")

    let result = blockchain.executeScript(script, [owner, alice, bob])
    Test.expect(result, Test.beSucceeded())
    let totals = result.returnValue! as! [UInt64]
    Test.assertEqual(UInt64(650), totals[0])
    Test.assertEqual(UInt64(350), totals[1])
    Test.assertEqual(UInt64(1000), totals[2])
}
