use namespace HH\Lib\Str;

abstract class Shape {
  abstract public function area(): float;

  public function summary(): string {
    return Str\format('area=%.1f', $this->area());
  }
}

final class Rectangle extends Shape {
  public function __construct(
    private float $width,
    private float $height,
  ) {}

  <<__Override>>
  public function area(): float {
    return $this->width * $this->height;
  }
}

<<__EntryPoint>>
function main(): void {
  $rect = new Rectangle(4.0, 5.0);
  echo $rect->summary() . "\n";
}
