// Tact LSP resolves hover type `(name: String): String` and go-to-definition for `greet`
fun greet(name: String): String {
    let sb: StringBuilder = beginString();
    sb.append("Hello, ");
    sb.append(name);
    return sb.toString();
}

contract Welcome {
    get fun message(): String {
        return greet("Ada");
    }
}
