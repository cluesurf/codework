vim9script

class Rectangle
    public var width: number
    public var height: number
    public var area: number

    def new(width: number, height: number)
        if width <= 0 || height <= 0
            throw 'Rectangle dimensions must be positive'
        endif
        this.width = width
        this.height = height
        this.area = width * height
    enddef
endclass

var rect = Rectangle.new(3, 6)
echo rect.area
