# BitBake OEEquivHash + file-checksums rebuild only invalidated module tasks
SUMMARY = "Two-module package demonstrating per-task incremental caching"
LICENSE = "MIT"
BB_SIGNATURE_HANDLER = "OEEquivHash"

SRC_URI = "file://moduleA.c file://moduleB.c"

do_compile_module_a[file-checksums] += "${WORKDIR}/moduleA.c:True"
do_compile_module_a() {
    ${CC} ${CFLAGS} -c "${WORKDIR}/moduleA.c" -o "${B}/moduleA.o"
}

do_compile_module_b[file-checksums] += "${WORKDIR}/moduleB.c:True"
do_compile_module_b() {
    ${CC} ${CFLAGS} -c "${WORKDIR}/moduleB.c" -o "${B}/moduleB.o"
}

do_link() {
    ${CC} ${LDFLAGS} "${B}/moduleA.o" "${B}/moduleB.o" -o "${B}/app"
}

addtask compile_module_a after do_unpack before do_link
addtask compile_module_b after do_unpack before do_link
addtask link after do_compile_module_a do_compile_module_b before do_build
