# Build greet-cli directly with the integrated BitBake toolchain: bitbake greet-cli
SUMMARY = "Command-line greeting executable"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

PN = "greet-cli"
PV = "1.0"
SRC_URI = "file://greet.c"

do_compile() {
    ${CC} ${CFLAGS} ${LDFLAGS} "${WORKDIR}/greet.c" -o "${B}/greet-cli"
}

do_install() {
    install -d "${D}${bindir}"
    install -m 0755 "${B}/greet-cli" "${D}${bindir}/greet-cli"
}
