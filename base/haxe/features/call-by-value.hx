class Main {
    static function addTenLocally(amount:Int):Int {
        amount = amount + 10;
        return amount;
    }

    static function main() {
        var price = 50;
        final updated = addTenLocally(price);
        trace('returned=$updated price=$price');
    }
}
