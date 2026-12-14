import Test

access(all) let blockchain = Test.newEmulatorBlockchain()

access(all) fun testEscrowStateTransitions() {
    let buyer: Address = 0x01
    let seller: Address = 0x02
    let arbiter: Address = 0x03

    let err = blockchain.deployContract(
        name: "EscrowStateMachine",
        path: "code.cdc",
        arguments: [buyer, seller, arbiter, UInt64(500)]
    )
    Test.expect(err, Test.beNil())

    let script = "import EscrowStateMachine from 0x0000000000000007\n"
        .concat("access(all) fun main(buyer: Address): UInt8 {\n")
        .concat("  EscrowStateMachine.fund(caller: buyer, depositAmount: 500)\n")
        .concat("  EscrowStateMachine.release(caller: buyer)\n")
        .concat("  return EscrowStateMachine.state.rawValue\n")
        .concat("}")

    let result = blockchain.executeScript(script, [buyer])
    Test.expect(result, Test.beSucceeded())
    Test.assertEqual(UInt8(2), result.returnValue! as! UInt8)
}
