package GreetingDemo
  function greet
    input String name;
    input String punctuation = "!";
    output String message;
  algorithm
    message := "Hello, " + name + punctuation;
  end greet;

  constant String excited = greet("Ada");
  constant String curious = greet("Ada", "?");
end GreetingDemo;
