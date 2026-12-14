int summarize () {
    var count = 42;
    var scores = new double[] { 1.5, 2.5 };
    return count + scores.length;
}

void main () {
    print ("%d\n", summarize ());
}
