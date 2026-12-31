package Math::RiceMath::Blackhole::Loader;
use strict;
use warnings;
use Carp           ();
use File::Basename ();
use File::Spec     ();
use FFI::CheckLib  ();

sub library_name {
    my ($os) = @_;
    return
          $os eq 'MSWin32' ? 'ricemath_blackhole_capi.dll'
        : $os eq 'darwin'  ? 'libricemath_blackhole_capi.dylib'
        :                    'libricemath_blackhole_capi.so';
}

sub find {
    my $given = $ENV{PERLRMATHBLACKHOLE_LIB};
    return $given if defined $given && length $given && -f $given;
    if (eval { require Alien::RiceMath; 1 }) {
        my @paths = eval { Alien::RiceMath->dynamic_libs };
        for my $path (@paths) { return $path if defined $path && -f $path }
    }
    my $system = FFI::CheckLib::find_lib(lib => 'ricemath_blackhole_capi');
    return $system if defined $system && -f $system;
    my $here   = File::Basename::dirname(File::Spec->rel2abs(__FILE__));
    my $root   = File::Spec->catdir($here, (File::Spec->updir) x 5);
    my $target = $ENV{CARGO_TARGET_DIR} || File::Spec->catdir($root, 'target');
    for my $profile (qw( release debug )) {
        my $path = File::Spec->catfile($target, $profile, library_name($^O));
        return $path if -f $path;
    }
    Carp::croak('Math::RiceMath::Blackhole: C library not found; install the ricemath-blackhole-capi '
            . 'shared library or optional Alien::RiceMath package; set PERLRMATHBLACKHOLE_LIB '
            . 'to the full library path. Build from source with '
            . '`cargo build --release -p ricemath-blackhole-capi`.');
}

1;
