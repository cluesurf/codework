# Strip timestamps and build paths for bit-for-bit identical binaries
SUMMARY = "Reproducible hello binary with deterministic SHA-256 output"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

inherit reproducible_build

BUILD_REPRODUCIBLE_BINARIES = "1"
SOURCE_DATE_EPOCH = "1700000000"
SRC_URI = "file://hello.c"

do_compile() {
    mkdir -p "${B}/dir1" "${B}/dir2"
    ${CC} ${CFLAGS} -fdebug-prefix-map="${B}/dir1=." -fmacro-prefix-map="${WORKDIR}=." \
        "${WORKDIR}/hello.c" -o "${B}/dir1/hello"
    ${CC} ${CFLAGS} -fdebug-prefix-map="${B}/dir2=." -fmacro-prefix-map="${WORKDIR}=." \
        "${WORKDIR}/hello.c" -o "${B}/dir2/hello"
    test "$(sha256sum "${B}/dir1/hello" | cut -d' ' -f1)" = \
         "$(sha256sum "${B}/dir2/hello" | cut -d' ' -f1)"
}
