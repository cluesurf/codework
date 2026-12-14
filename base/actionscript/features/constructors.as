package demo {
    public class Rectangle {
        public var width:Number;
        public var height:Number;
        public var area:Number;

        public function Rectangle(width:Number, height:Number) {
            if (width <= 0 || height <= 0) {
                throw new ArgumentError("dimensions must be positive");
            }
            this.width = width;
            this.height = height;
            this.area = width * height;
        }
    }
}
