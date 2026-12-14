let greet = (~punctuation="!", name) => "Hello, " ++ name ++ punctuation;

let () = {
  let defaultGreeting = greet("Ada");
  let questionGreeting = greet(~punctuation="?", "Ada");
  assert(defaultGreeting == "Hello, Ada!");
  assert(questionGreeting == "Hello, Ada?");
  Printf.printf("%s | %s\n", defaultGreeting, questionGreeting);
};
