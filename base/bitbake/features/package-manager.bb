# Minimal BitBake package recipe built with: bitbake hello-demo
SUMMARY = "Minimal hello-demo package"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

PN = "hello-demo"
PV = "1.0"
SRC_URI = "file://hello-demo.sh"

do_install() {
    install -d "${D}${bindir}"
    install -m 0755 "${WORKDIR}/hello-demo.sh" "${D}${bindir}/hello-demo"
}
