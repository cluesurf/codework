// Stan string literals are double-quoted and appear in print, reject, and fatal_error.
// Stan has no runtime string variable type; print appends a trailing newline.
functions {
  void emit_greeting(int include_quote_note) {
    print("Hello, 'world'\n");
    if (include_quote_note) {
      print("String literals pass straight to C++ output streams.");
    }
  }
}

transformed data {
  emit_greeting(1);
}
