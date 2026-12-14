struct Palette {
    first: String;
    second: String;
    third: String;
}

fun joinTwo(
    first: String,
    second: String,
): String {
    let colors: Palette = Palette{
        first: "red",
        second: "green",
        third: "blue",
    };
    let sb: StringBuilder = beginString();
    sb.append(first);
    sb.append(second);
    sb.append(colors.first);
    return sb.toString();
}
