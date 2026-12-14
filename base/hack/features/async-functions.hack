async function fetchGreeting(string $name): Awaitable<string> {
  await \HH\Asio\later();
  return "Hello, {$name}!";
}

<<__EntryPoint>>
async function main(): Awaitable<void> {
  $greeting = await fetchGreeting('Ada');
  echo $greeting . "\n";
}
