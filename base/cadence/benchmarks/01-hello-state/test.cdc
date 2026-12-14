import Test

access(all) let blockchain = Test.newEmulatorBlockchain()

access(all) fun testInitialGreeting() {
    let err = blockchain.deployContract(
        name: "HelloState",
        path: "code.cdc",
        arguments: ["Hello, world!"]
    )
    Test.expect(err, Test.beNil())

    let result = blockchain.executeScript(
        "import HelloState from 0x0000000000000007\naccess(all) fun main(): String { return HelloState.getGreeting() }",
        []
    )
    Test.expect(result, Test.beSucceeded())
    Test.assertEqual("Hello, world!", result.returnValue! as! String)

    let versionResult = blockchain.executeScript(
        "import HelloState from 0x0000000000000007\naccess(all) fun main(): UInt64 { return HelloState.getVersion() }",
        []
    )
    Test.expect(versionResult, Test.beSucceeded())
    Test.assertEqual(UInt64(1), versionResult.returnValue! as! UInt64)
}
