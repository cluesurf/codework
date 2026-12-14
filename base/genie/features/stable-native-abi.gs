[indent=4]

[CCode (cname = "Color")]
public struct Color
    red : uint8
    green : uint8
    blue : uint8

    construct (red : uint8, green : uint8, blue : uint8)
        this.red = red
        this.green = green
        this.blue = blue

[CCode (cname = "color_luminance")]
public def luminance (color : Color) : uint8
    return (uint8) ((color.red * 299 + color.green * 587 + color.blue * 114) / 1000)

init
    var gray = Color (128, 128, 128)
    print ("%u", luminance (gray))
