// Emits a stable C ABI struct layout and exported C symbol:
// valac --library=color -H color.h -X -shared -X -fPIC -o libcolor.so stable-native-abi.vala
[CCode (cname = "Color")]
public struct Color {
    public uint8 red;
    public uint8 green;
    public uint8 blue;
}

[CCode (cname = "luminance")]
public uint8 luminance (Color color) {
    return (uint8) (((int) color.red + (int) color.green + (int) color.blue) / 3);
}

void main () {
    var gray = Color () { red = 128, green = 128, blue = 128 };
    print ("%u\n", luminance (gray));
}
