// AspectJ inter-type declaration reopens Integer with a new method
public aspect IntegerExtensions {
    public boolean Integer.isEvenNumber() {
        return this.intValue() % 2 == 0;
    }

    public static boolean[] check() {
        boolean evenFour = Integer.valueOf(4).isEvenNumber();
        boolean evenSeven = Integer.valueOf(7).isEvenNumber();
        return new boolean[] { evenFour, evenSeven }; // { true, false }
    }
}
