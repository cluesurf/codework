// Compile to portable HHBC bytecode: hhvm --hphp -t hhbc -o build hello.hack
// Execute on HHVM: hhvm -vRepo.Authoritative=true -vRepo.Central.Path=build/hhvm.hhbc hello.hack
function hello(): void {
  echo "Hello, Ada!\n";
}

<<__EntryPoint>>
function main(): void {
  hello();
}
