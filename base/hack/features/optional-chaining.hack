final class Profile {
  public function __construct(public ?string $city) {}
}

final class User {
  public function __construct(public ?Profile $profile) {}
}

function cityOf(?User $user): string {
  return $user?->profile?->city ?? 'unknown';
}

<<__EntryPoint>>
function main(): void {
  echo cityOf(new User(new Profile('Berkeley'))) . "\n";
  echo cityOf(new User(null)) . "\n";
  echo cityOf(null) . "\n";
}
