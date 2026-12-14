# Run directly via the BitBake interpreter with zero compiled artifacts:
# bitbake -e source-interpretation.bb
GREETING = "Hello, Ada!"

python () {
    bb.plain(d.getVar("GREETING"))
}
