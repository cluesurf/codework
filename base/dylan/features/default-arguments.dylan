define function greet (name :: <string>, #key punctuation :: <string> = "!")
 => (message :: <string>)
  concatenate("Hello, ", name, punctuation)
end function;

greet("Ada");                    // "Hello, Ada!"
greet("Ada", punctuation: "?");  // "Hello, Ada?"
