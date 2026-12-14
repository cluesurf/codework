namespace ShellSecurity {
  use namespace HH\Lib\Regex;
  newtype SafeCommand = string;

  final class TaintedInput {
    public function __construct(private string $raw) {}
    public function append(string $suffix): self { return new self($this->raw . $suffix); }
    public function raw(): string { return $this->raw; }
  }

  function allow_alnum(TaintedInput $input): SafeCommand {
    $raw = $input->raw();
    if (!Regex\matches($raw, re"/^[A-Za-z0-9]+$/")) {
      throw new \InvalidArgumentException('taint violation blocked');
    }
    return $raw;
  }
  function exec_shell(SafeCommand $command): string { return 'allowed:' . $command; }
}

namespace {
  <<__EntryPoint>>
  function main(): void {
    $user_arg = (new ShellSecurity\TaintedInput('report'))->append('42');
    // ShellSecurity\exec_shell($user_arg) is rejected statically until sanitized.
    echo ShellSecurity\exec_shell(ShellSecurity\allow_alnum($user_arg)) . "\n";
  }
}
