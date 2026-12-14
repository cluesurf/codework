class CallByValue {
    //@ ensures \result == amount + 10;
    //@ pure
    static int addTenLocally(int amount) {
        amount = amount + 10;
        return amount;
    }

    public static void main(String[] args) {
        int price = 50;
        int adjusted = addTenLocally(price);
        //@ assert adjusted == 60 && price == 50;
        System.out.println(adjusted + " " + price);
    }
}
