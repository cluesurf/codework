class IncrementOperators {
    public static void main(String[] args) {
        int counter = 5;
        int before = counter++;
        //@ assert before == 5 && counter == 6;
        int after = ++counter;
        //@ assert after == 7 && counter == 7;
        System.out.println(before + " " + after + " " + counter);
    }
}
