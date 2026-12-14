int evaluate_expression(string source) {
    program compiled = compile_string("int run() { return " + source + "; }");
    return compiled()->run();
}

int main() {
    write("%d %d\n",
          evaluate_expression("6 * 7"),
          evaluate_expression("10 + 5 * 2"));
    return 0;
}
