interface Greeter {
  public function greet(string $name): string;
}

final class FriendlyGreeter implements Greeter {
  public function greet(string $name): string {
    return "Hello, {$name}!";
  }
}

function welcome(Greeter $greeter, string $name): string {
  return $greeter->greet($name);
}

<<__EntryPoint>>
function main(): void {
  echo welcome(new FriendlyGreeter(), 'Ada') . "\n";
}
