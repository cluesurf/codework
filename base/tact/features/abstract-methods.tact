trait Shape {
    abstract fun area(): Int;

    fun summary(): String {
        let sb: StringBuilder = beginString();
        sb.append("area=");
        sb.append(self.area().toString());
        return sb.toString();
    }
}

contract Rectangle with Shape {
    width: Int = 4;
    height: Int = 5;

    override fun area(): Int {
        return self.width * self.height;
    }
}
