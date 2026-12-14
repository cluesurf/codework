trait Animal {
    virtual fun sound(): String {
        return "...";
    }
}

contract Dog with Animal {
    override fun sound(): String {
        return "woof";
    }
}

contract Cat with Animal {
    override fun sound(): String {
        return "meow";
    }
}
