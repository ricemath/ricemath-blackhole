package Math::RiceMath::Blackhole::Error;
use strict;
use warnings;

our $VERSION = '0.001';

use overload
    '""'     => sub { $_[0]->message },
    'bool'   => sub { 1 },
    fallback => 1;

sub new {
    my ($class, %f) = @_;
    my $self = {
        kind     => $f{kind}     // 'Internal',
        argument => $f{argument} // q{},
        reason   => $f{reason}   // q{},
        line     => $f{line}     // 0,
        index    => $f{index},
    };
    return bless $self, $class;
}

sub throw {
    my ($class, %f) = @_;
    die $class->new(%f);
}

sub kind     { return $_[0]{kind} }
sub argument { return $_[0]{argument} }
sub reason   { return $_[0]{reason} }
sub line     { return $_[0]{line} }

sub message {
    my ($self) = @_;
    my $arg = length $self->{argument} ? " ($self->{argument})" : q{};
    return "$self->{kind}: $self->{reason}$arg";
}

1;
