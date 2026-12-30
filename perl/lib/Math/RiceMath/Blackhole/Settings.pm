package Math::RiceMath::Blackhole::Settings;
use strict;
use warnings;

our $VERSION = '0.001';

# A settings object holds the bytes of the settings block of the C library.
# Copying the string copies the settings.
sub new {
    my ($class, $bytes) = @_;
    return bless {bytes => $bytes}, $class;
}

sub bytes { return $_[0]{bytes} }

sub clone { return ref($_[0])->new($_[0]{bytes} . q{}) }

1;
