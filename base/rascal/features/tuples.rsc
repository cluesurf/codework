module TuplesDemo

tuple[str, int] inventor() = <"Ada", 1843>;

str describeInventor() {
    tuple[str, int] pair = inventor();
    return "<pair[0]> (<pair[1]>)";
}
