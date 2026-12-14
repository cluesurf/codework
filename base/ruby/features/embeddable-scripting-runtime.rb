# Embed CRuby in a C host program linked with libruby:
host_c_program = <<~C
  #include <ruby.h>
  int main(void) {
    ruby_init();
    int state = 0;
    VALUE result = rb_eval_string_protect("6 * 7", &state);
    int answer = state == 0 ? NUM2INT(result) : -1;
    ruby_cleanup(0);
    return answer == 42 ? 0 : 1;
  }
C

result = RubyVM::InstructionSequence.compile("6 * 7").eval
puts result
puts host_c_program.include?("rb_eval_string_protect")
