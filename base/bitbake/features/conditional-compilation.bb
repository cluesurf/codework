# BitBake overrides select target-specific branches at parse time
PLATFORM_SEP = "/"
PLATFORM_SEP:mingw32 = "\\"

def platform_sep(d):
    return d.getVar("PLATFORM_SEP")

do_compile() {
    echo "Unix separator: ${PLATFORM_SEP}"
}

do_compile:mingw32() {
    echo "Windows separator: ${PLATFORM_SEP}"
}
addtask compile
