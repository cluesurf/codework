import 'package:meta/meta.dart';

class TokenIssuer {
  @nonVirtual
  String algorithm() => 'SHA-256';

  String label() => 'default';
}

class CustomIssuer extends TokenIssuer {
  @override
  String label() => 'custom';
  // Overriding algorithm() triggers invalid_override_of_non_virtual_member in dart analyze.
}

void main() {
  final issuer = CustomIssuer();
  print('${issuer.label()}: ${issuer.algorithm()}');
}
