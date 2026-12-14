// Formatted deterministically in canonical 4-space Tact style
fun greet(name: String): String {
    let sb: StringBuilder = beginString();
    sb.append("Hello, ");
    sb.append(name);
    return sb.toString();
}
