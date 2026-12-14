function display_name(?string $nickname): string {
  return $nickname === null ? 'guest' : $nickname;
}

<<__EntryPoint>>
function main(): void {
  $nickname = null;
  echo display_name($nickname) . "\n";
  echo display_name('Ada') . "\n";
}
