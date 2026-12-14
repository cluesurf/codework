class Rectangle {
    public final width:Int;
    public final height:Int;
    public final area:Int;

    public function new(width:Int, height:Int) {
        if (width <= 0 || height <= 0) {
            throw new haxe.Exception("Width and height must be positive");
        }
        this.width = width;
        this.height = height;
        this.area = width * height;
    }
}

class Main {
    static function main() {
        final rect = new Rectangle(3, 6);
        trace('${rect.width}x${rect.height} area=${rect.area}');
    }
}
