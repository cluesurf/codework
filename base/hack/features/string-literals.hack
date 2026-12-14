use namespace HH\Lib\Str;

<<__EntryPoint>>
function main(): void {
  $greeting = "Hello, \"world\"\n";
  echo $greeting;
  echo Str\length($greeting) . "\n";
}
