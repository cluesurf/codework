pub c struct Color {
    red: u8;
    green: u8;
    blue: u8;
}

export c("luminance") fn luminance(color: Color): u8 {
    const sum: u16 = (color.red as u16) + (color.green as u16) + (color.blue as u16);
    return (sum / 3) as u8;
}

const gray = Color{ red: 128, green: 128, blue: 128 };
const level: u8 = luminance(gray);
