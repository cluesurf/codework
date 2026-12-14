# Makefile.PL (ExtUtils::MakeMaker) and cpanfile:
#   use ExtUtils::MakeMaker;
#   WriteMakefile(
#       NAME    => "Hello::Demo",
#       VERSION => "0.1.0",
#   );
#
# Install dependencies and build: cpanm --installdeps . && perl Makefile.PL && make
use v5.40;

sub main() {
    say "hello-demo";
}

main();
