% Install the MiniZinc Language Server (minizinc-lsp) for hover types and go-to-definition:
%   cargo install minizinc-lsp
%   minizinc-lsp --stdio

% Hovering `greet` in an LSP editor shows: function string: greet(string: name)
function string: greet(string: name) =
  "Hello, " ++ name ++ "!";

string: message = greet("Ada");
constraint assert(message == "Hello, Ada!", "unexpected greeting");

solve satisfy;
output [
  message, "\n"
];
