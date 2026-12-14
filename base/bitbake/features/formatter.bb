# Format canonically with the OpenEmbedded recipe formatter: oelint-adv --fix formatter.bb
SUMMARY = "Canonically formatted BitBake recipe"
LICENSE = "MIT"

def greet(name):
    return f"Hello, {name}!"

GREET_OUTPUT := "${@greet('Ada')}"

do_greet() {
    echo "${GREET_OUTPUT}"
}
addtask greet
