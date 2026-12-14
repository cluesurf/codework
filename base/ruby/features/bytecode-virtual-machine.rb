source = 'puts "Hello, Ada!"'
sequence = RubyVM::InstructionSequence.compile(source)
bytecode = sequence.to_binary

loaded = RubyVM::InstructionSequence.load_from_binary(bytecode)
loaded.eval
