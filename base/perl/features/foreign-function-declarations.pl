use v5.40;

# Standard Perl FFI via CPAN library FFI::Platypus (cpanm FFI::Platypus):
sub bind_c_abs() {
    require FFI::Platypus;
    my $ffi = FFI::Platypus->new(api => 2, lib => [undef]);
    $ffi->attach([ abs => "c_abs" ] => ["int"] => "int");
    return __PACKAGE__->can("c_abs");
}

if (eval { require FFI::Platypus; 1 }) {
    my $c_abs = bind_c_abs();
    say $c_abs->(-42);
    say $c_abs->(17);
}
