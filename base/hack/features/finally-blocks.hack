use namespace HH\Lib\Str;

final class CleanupLog {
  public vec<string> $entries = vec[];
}

function runWithCleanup(bool $shouldFail, CleanupLog $log): void {
  try {
    $log->entries[] = 'open';
    if ($shouldFail) {
      throw new RuntimeException('failure');
    }
  } finally {
    $log->entries[] = 'closed';
  }
}

<<__EntryPoint>>
function main(): void {
  $okLog = new CleanupLog();
  runWithCleanup(false, $okLog);
  echo Str\join($okLog->entries, ', ') . "\n";
  $failLog = new CleanupLog();
  try { runWithCleanup(true, $failLog); } catch (RuntimeException $_) {}
  echo Str\join($failLog->entries, ', ') . "\n";
}
