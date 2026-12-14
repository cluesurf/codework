int resolve_timeout (int? timeout) {
    return timeout ?? 30;
}

void main () {
    print ("%d %d %d\n", resolve_timeout (null), resolve_timeout (0), resolve_timeout (10));
}
