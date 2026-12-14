final class Route implements HH\MethodAttribute {
  public function __construct(public string $path) {}
}

final class HealthController {
  <<Route('/health')>>
  public function healthCheck(): string {
    return 'ok';
  }
}

<<__EntryPoint>>
function main(): void {
  $method = new ReflectionMethod(HealthController::class, 'healthCheck');
  $route = $method->getAttributeClass(Route::class);
  echo ($route?->path ?? '') . "\n";
}
