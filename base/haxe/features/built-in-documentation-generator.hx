// Emit XML metadata and build HTML docs with Haxe's official dox tool:
// haxe -xml docs.xml -main Billing --no-output && haxelib run dox -i docs.xml -o docs
class Billing {
    /**
     * Computes a price with tax applied.
     *
     * @param price The base price before tax.
     * @param rate The decimal tax rate (for example 0.08).
     * @return The total price including tax.
     */
    public static function addTax(price:Float, rate:Float):Float {
        return price * (1.0 + rate);
    }

    static function main() {
        trace(addTax(100.0, 0.08));
    }
}
