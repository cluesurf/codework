class DivisibilityOps extends Object;

static final operator(24) bool Divides(int A, int B) {
    return (B % A) == 0;
}

function bool CheckDivides() {
    return 3 Divides 12;
}
