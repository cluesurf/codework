final class AppEnv {
  public static string $mode = 'prod';
}

function readConfig()[read_globals]: string {
  return readonly AppEnv::$mode;
}

function withEnv(
  string $mode,
  (function()[read_globals]: string) $reader,
)[globals]: string {
  AppEnv::$mode = $mode;
  return $reader();
}

// Pure callers with [] lack [read_globals], so calling readConfig() inside
// pureCaller() is rejected statically by the Hack typechecker.
function pureCaller()[]: string {
  return 'no-env-access';
}

<<__EntryPoint>>
function main(): void {
  echo withEnv('prod', readConfig<>) . "\n";
}
