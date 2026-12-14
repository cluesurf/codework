Integer addTenLocally(Integer amount) {
    variable Integer localAmount = amount;
    localAmount = localAmount + 10;
    return localAmount;
}

shared void run() {
    variable Integer price = 50;
    Integer updated = addTenLocally(price);
    print("returned=``updated`` callerPrice=``price``");
}
