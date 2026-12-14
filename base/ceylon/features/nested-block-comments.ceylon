Integer activeValue() {
    /* Outer block comment disables an older branch:
       /* Inner block comment wraps a disabled expression:
          Integer disabled = 10 + 20;
       */
       return 0;
    */
    return 42;
}

shared void run() {
    print(activeValue());
}
