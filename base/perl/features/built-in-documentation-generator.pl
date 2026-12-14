use v5.40;
use Pod::Simple::HTML;

=head1 NAME

Pricing - Tax calculation helpers

=head2 add_tax($price, $rate)

Returns the total price after applying a fractional tax rate.

=cut

sub add_tax($price, $rate) {
    return sprintf("%.2f", $price * (1 + $rate)) + 0;
}

# Generate browsable HTML reference: pod2html --infile=pricing.pl --outfile=pricing.html
my $generator = Pod::Simple::HTML->new();
$generator->output_string(\my $html);
$generator->parse_file(__FILE__);

say add_tax(100.0, 0.08);
say $html =~ /add_tax/ ? "documented" : "missing";
