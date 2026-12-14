contract GreetingDemo {
  entry check_greeting() {
    let greeting: string = "Hello, \"world\"\n";
    guard greeting.len() == 15;
    guard greeting.ends_with("\n");
    emit GreetingChecked(greeting);
  }

  event GreetingChecked(message: string);
}
