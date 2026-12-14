class TokenIssuer {
  final public function algorithm(): string {
    return 'SHA-256';
  }

  public function label(): string {
    return 'default';
  }
}

final class CustomIssuer extends TokenIssuer {
  <<__Override>>
  public function label(): string {
    return 'custom';
  }
  // Overriding algorithm() here is rejected statically because it is final.
}

<<__EntryPoint>>
function main(): void {
  $issuer = new CustomIssuer();
  echo $issuer->algorithm() . ' (' . $issuer->label() . ")\n";
}
