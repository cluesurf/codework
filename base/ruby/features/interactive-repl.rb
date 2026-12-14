# Interactive session with standard Ruby REPL (irb):
#   irb(main):001> x = 21
#   => 21
#   irb(main):002> x * 2
#   => 42
def run_repl_session(inputs)
  session = binding
  inputs.map { |line| session.eval(line) }
end

outputs = run_repl_session(["x = 21", "x * 2"])
puts outputs.last
