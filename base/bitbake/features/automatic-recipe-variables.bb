# BitBake populates automatic recipe variables (${B}, ${WORKDIR}, ${SRC_URI})
SUMMARY = "Concatenate source inputs using automatic recipe variables"
LICENSE = "MIT"

SRC_URI = "file://src/a.txt file://src/b.txt"
TARGET_OUTPUT = "${B}/out/app.txt"

do_compile() {
    mkdir -p "${B}/out"
    inputs=""
    for entry in ${SRC_URI}; do
        relpath="${entry#file://}"
        inputs="${inputs} ${WORKDIR}/${relpath}"
    done
    cat ${inputs} > "${TARGET_OUTPUT}"
}
addtask compile after do_unpack before do_build
