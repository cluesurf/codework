funcdef int IntFn(int);

class Adder {
    int step;
    Adder(int step) { this.step = step; }
    int apply(int x) { return x + step; }
}

IntFn@ makeAdder(int step) {
    Adder@ adder = Adder(step);
    return IntFn(adder.apply);
}

void main() {
    IntFn@ addFive = makeAdder(5);
    IntFn@ anon = function(int x) { return x + 5; };
    print(addFive(7) + " " + anon(7) + "\n");
}
