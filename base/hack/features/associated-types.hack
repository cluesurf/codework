interface Container {
  abstract const type TItem;
  public function get(): this::TItem;
}

final class IntBox implements Container {
  const type TItem = int;

  public function __construct(private int $value) {}

  public function get(): this::TItem {
    return $this->value;
  }
}

<<__EntryPoint>>
function main(): void {
  $box = new IntBox(42);
  echo $box->get() . "\n";
}
