trait Summarizable {
    abstract fun summary(): String;
}

contract Article with Summarizable {
    title: String;

    init(title: String) {
        self.title = title;
    }

    override fun summary(): String {
        return self.title;
    }
}
