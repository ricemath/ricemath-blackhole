package Math::RiceMath::Blackhole::Uncertain;
use strict;
use warnings;

our $VERSION = '0.001';

use overload
    '0+'     => sub { $_[0]{value} },
    '""'     => sub { $_[0]{value} . ' +- ' . $_[0]{std_dev} },
    fallback => 1;

sub new {
    my ($class, %f) = @_;
    my $self = {
        value    => $f{value},
        std_dev  => $f{std_dev} // 0,
        warning  => $f{warning},
        gradient => $f{gradient},
    };
    return bless $self, $class;
}

sub value    { return $_[0]{value} }
sub std_dev  { return $_[0]{std_dev} }
sub warning  { return $_[0]{warning} }
sub gradient { return $_[0]{gradient} }

1;
