interface HasSummary {
  public function summary(): string;
}

trait Summarizable {
  require implements HasSummary;
  abstract public function title(): string;

  public function summary(): string {
    return 'Article: ' . $this->title();
  }
}

final class Article implements HasSummary {
  use Summarizable;

  public function __construct(private string $heading) {}
  public function title(): string { return $this->heading; }
}

function printSummary<T as HasSummary>(T $item): string {
  return $item->summary();
}

<<__EntryPoint>>
function main(): void {
  echo printSummary(new Article('Notes')) . "\n";
}
