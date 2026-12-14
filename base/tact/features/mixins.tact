trait Timestamped {
    fun tag(text: String): String {
        let sb: StringBuilder = beginString();
        sb.append("[2026] ");
        sb.append(text);
        return sb.toString();
    }
}

contract Note with Timestamped {
    get fun label(): String { return self.tag("hello"); }
}

contract Alert with Timestamped {
    get fun label(): String { return self.tag("disk"); }
}
