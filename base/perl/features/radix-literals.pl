use v5.40;

my $binary      = 0b101010;
my $octal       = 0o52;
my $hexadecimal = 0x2A;

say "$binary $octal $hexadecimal";
say ($binary == $octal && $octal == $hexadecimal ? "true" : "false");
