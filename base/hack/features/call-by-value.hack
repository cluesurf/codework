function addTenLocally(int $amount): int {
  $amount = $amount + 10;
  return $amount;
}

<<__EntryPoint>>
function main(): void {
  $price = 50;
  $updated = addTenLocally($price);
  echo "returned={$updated}, price={$price}\n";
}
