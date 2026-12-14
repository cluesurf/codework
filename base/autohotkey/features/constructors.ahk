#Requires AutoHotkey v2.0

class Rectangle {
    __New(width, height) {
        if width <= 0 || height <= 0 {
            throw ValueError("Dimensions must be positive")
        }
        this.width := width
        this.height := height
        this.area := width * height
    }
}

box := Rectangle(3, 6) ; box.area == 18
