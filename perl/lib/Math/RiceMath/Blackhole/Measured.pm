package Math::RiceMath::Blackhole::Measured;
use strict;
use warnings;

our $VERSION = '0.001';

use FFI::Platypus::Record;

# The C struct rm_blackhole_measured: a value and its standard deviation.
record_layout_1(double => 'value', double => 'std_dev');

1;
