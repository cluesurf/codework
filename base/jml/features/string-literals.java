class StringLiterals {
    public static void main(String[] args) {
        String greeting = "Hello, \"world\"\n";
        //@ assert greeting.length() == 15;
        //@ assert greeting.charAt(greeting.length() - 1) == '\n';
        System.out.print(greeting);
        System.out.println(greeting.length());
    }
}
