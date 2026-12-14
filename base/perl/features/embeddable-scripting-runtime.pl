use v5.40;

# Host C embedding via Perl's perlembed API (<EXTERN.h>, <perl.h>):
#   PerlInterpreter *my_perl = perl_alloc();
#   perl_construct(my_perl);
#   perl_parse(my_perl, NULL, 3, (char *[]){"", "-e", "0"}, NULL);
#   IV result = SvIV(eval_pv("6 * 7", TRUE));  // 42
#   perl_destruct(my_perl);
#   perl_free(my_perl);

sub host_run_script($expression) {
    my $result = eval $expression;
    die $@ if $@;
    return $result;
}

say host_run_script("6 * 7");
