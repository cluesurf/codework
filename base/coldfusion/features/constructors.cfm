component {
    public Rectangle function init(required numeric width, required numeric height) {
        if (width <= 0 || height <= 0) {
            throw(type="InvalidDimensions", message="Dimensions must be positive");
        }
        this.width = width;
        this.height = height;
        this.area = width * height;
        return this;
    }
}
// new Rectangle(3, 6).area == 18; new Rectangle(-1, 4) throws InvalidDimensions
