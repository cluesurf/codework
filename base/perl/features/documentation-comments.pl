use v5.40;

=head2 double($n)

Doubles the numeric argument C<$n> and returns the resulting product.

=cut

sub double($n) {
    return $n * 2;
}

say double(6);
