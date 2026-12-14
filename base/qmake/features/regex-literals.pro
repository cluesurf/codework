# QMake evaluates regex patterns via contains() and ~= without slash literals
semverPattern = "^[0-9]+\\.[0-9]+\\.[0-9]+$"

defineTest(isSemver) {
    candidate = $$1
    contains(candidate, $$semverPattern): return(true)
    return(false)
}

isSemver("1.4.2"): message("1.4.2: true")
!isSemver("v1.4"): message("v1.4: false")
