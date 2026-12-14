// Compiles via `tact` into portable TVM bytecode (.boc) executed on the TON Virtual Machine
contract Hello {
    get fun greeting(): String {
        return "Hello, Ada!";
    }
}
