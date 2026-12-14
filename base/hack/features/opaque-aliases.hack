namespace Auth {
  use namespace HH\Lib\Str;

  newtype Token = string;

  function issueToken(string $raw): Token {
    return $raw;
  }

  function tokenPrefix(Token $token): string {
    return Str\slice($token, 0, 3);
  }
}

namespace {
  // Outside the defining file, Token is opaque: passing a raw string to
  // Auth\tokenPrefix('abc123') is rejected by the Hack typechecker.
  <<__EntryPoint>>
  function main(): void {
    $token = Auth\issueToken('abc123');
    echo Auth\tokenPrefix($token) . "\n";
  }
}
