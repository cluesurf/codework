function greet "Transpiled to C source by Modelica compilers such as omc"
  input String name;
  output String message;
algorithm
  message := "Hello, " + name + "!";
end greet;

model RunGreeting
  constant String outputText = greet("Ada");
initial algorithm
  Modelica.Utilities.Streams.print(outputText);
end RunGreeting;
