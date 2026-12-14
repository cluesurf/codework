final class Rectangle {
  public int $area;

  public function __construct(
    public int $width,
    public int $height,
  ) {
    if ($width <= 0 || $height <= 0) {
      throw new InvalidArgumentException('dimensions must be positive');
    }
    $this->area = $width * $height;
  }
}

<<__EntryPoint>>
function main(): void {
  $rect = new Rectangle(3, 6);
  echo "{$rect->width}x{$rect->height}={$rect->area}\n";
  try {
    new Rectangle(-1, 4);
  } catch (InvalidArgumentException $error) {
    echo $error->getMessage() . "\n";
  }
}
