// Incremental typecheck server: hh_client check (backed by hh_server + Watchman)
// Editing ModuleB::compute invalidates only ModuleB while ModuleA stays cached.
namespace ModuleA {
  function baseOffset(): int {
    return 10;
  }
}

namespace ModuleB {
  function compute(int $value): int {
    return \ModuleA\baseOffset() + ($value * 2);
  }
}

namespace {
  <<__EntryPoint>>
  function main(): void {
    echo \ModuleB\compute(6) . "\n";
  }
}
