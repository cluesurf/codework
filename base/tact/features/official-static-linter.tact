// Official Tact static analysis (Misti) flags unused `temp` and redundant `flag == true`
fun checkFlag(flag: Bool): Bool {
    let temp: Int = 5;
    if (flag == true) {
        return true;
    }
    return false;
}
