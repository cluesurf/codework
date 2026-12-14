my Int $binary = 0b101010;
my Int $octal  = 0o52;
my Int $hex    = 0x2A;

say ($binary, $octal, $hex).join(' ');
say $binary == $octal == $hex == 42;
