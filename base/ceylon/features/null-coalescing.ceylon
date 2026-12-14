Integer resolveTimeout(Integer? configured) => configured else 30;

shared void run() {
    print(resolveTimeout(null));
    print(resolveTimeout(0));
    print(resolveTimeout(10));
}
