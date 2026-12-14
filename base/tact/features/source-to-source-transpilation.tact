// Compiled by `tact --config tact.config.json` into readable FunC (.fc) and TypeScript wrappers
fun greet(name: String): String {
    let sb: StringBuilder = beginString();
    sb.append("Hello, ");
    sb.append(name);
    sb.append("!");
    return sb.toString();
}

contract Greeter {
    get fun hello(): String {
        return greet("Ada");
    }
}
