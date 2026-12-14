class Product {
    public final label:String;
    public final price:Int;

    public function new(label:String, price:Int) {
        this.label = label;
        this.price = price;
    }
}

class Main {
    static function printLabel(item:{label:String}):String {
        return 'Label is ${item.label}';
    }

    static function main() {
        trace(printLabel(new Product("Tea", 5)));
    }
}
