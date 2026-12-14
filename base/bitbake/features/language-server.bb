# Inspect with the official Yocto BitBake LSP: language-server-bitbake
SUMMARY = "Greeting helper inspected via BitBake Language Server"
LICENSE = "MIT"

def greet(name: str) -> str:
    return f"Hello, {name}!"

GREET_OUTPUT := "${@greet('Ada')}"
GREET_OUTPUT[doc] = "Formatted greeting string produced by greet(name)"

python do_check_greet() {
    assert d.getVar("GREET_OUTPUT") == "Hello, Ada!"
}
addtask check_greet
