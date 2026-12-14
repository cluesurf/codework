# Cross-compile hello for multiple target architectures via BitBake multiconfig
# Build both targets: bitbake mc:x86-64-linux:hello mc:aarch64-darwin:hello
SUMMARY = "Cross-compiled greeting binary"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

BBMULTICONFIG = "x86-64-linux aarch64-darwin"
SRC_URI = "file://hello.c"

do_compile() {
    bbnote "Cross-compiling hello for ${TARGET_SYS} (${TARGET_ARCH})"
    ${CC} ${CFLAGS} ${LDFLAGS} "${WORKDIR}/hello.c" -o "${B}/hello"
}

do_install() {
    install -d "${D}${bindir}"
    install -m 0755 "${B}/hello" "${D}${bindir}/hello"
}
