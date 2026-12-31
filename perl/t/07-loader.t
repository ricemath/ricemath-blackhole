use strict;
use warnings;
use Test::More;
use File::Spec;
use File::Temp    qw( tempdir );
use FFI::CheckLib ();
use Math::RiceMath::Blackhole::Loader;

my $dir  = tempdir(CLEANUP => 1);
my $path = File::Spec->catfile($dir, 'library');
open my $fh, '>', $path or die "cannot create $path: $!";
close $fh or die "cannot close $path: $!";
my @calls;
my $system;
my @alien;
{
    local *FFI::CheckLib::find_lib = sub { push @calls, 'system'; return $system };
    local $INC{'Alien/RiceMath.pm'} = __FILE__;
    local *Alien::RiceMath::dynamic_libs;
    *Alien::RiceMath::dynamic_libs = sub { push @calls, 'alien'; return @alien };
    local $ENV{PERLRMATHBLACKHOLE_LIB} = $path;
    local $ENV{CARGO_TARGET_DIR}       = $dir;
    is(Math::RiceMath::Blackhole::Loader::find(), $path, 'explicit library comes first');
    is_deeply(\@calls, [], 'explicit library needs no discovery');
    delete $ENV{PERLRMATHBLACKHOLE_LIB};
    @alien = ($path);
    is(Math::RiceMath::Blackhole::Loader::find(), $path, 'optional Alien library');
    is_deeply(\@calls, ['alien'], 'Alien comes before the system');
    @calls  = ();
    @alien  = ();
    $system = $path;
    is(Math::RiceMath::Blackhole::Loader::find(), $path, 'system library');
    is_deeply(\@calls, ['alien', 'system'], 'system discovery follows Alien');
    {
        local $INC{'Alien/RiceMath.pm'}    = undef;
        local $ENV{PERLRMATHBLACKHOLE_LIB} = File::Spec->catfile($dir, 'missing');
        @calls = ();
        is(Math::RiceMath::Blackhole::Loader::find(), $path, 'absent Alien and invalid override fall through');
        is_deeply(\@calls, ['system'], 'Alien is never a hard dependency');
    }
    {
        local *Alien::RiceMath::dynamic_libs = sub { die 'Alien provider unavailable' };
        is(Math::RiceMath::Blackhole::Loader::find(), $path, 'failed Alien discovery falls through');
    }
    $system = undef;
    my $ok = eval { Math::RiceMath::Blackhole::Loader::find(); 1 };
    ok(!$ok, 'missing library fails');
    like($@, qr/PERLRMATHBLACKHOLE_LIB/,  'error names the library variable');
    like($@, qr/Alien::RiceMath/,         'error names the optional package');
    like($@, qr/ricemath-blackhole-capi/, 'error names the C library package');
    my $loaded = eval { require Math::RiceMath::Blackhole; 1 };
    ok(!$loaded, 'loading the main module without a library fails');
    like($@, qr/C library not found.*Alien::RiceMath.*PERLRMATHBLACKHOLE_LIB/s, 'one actionable load error');
    my @errors = $@ =~ /C library not found/g;
    is(scalar @errors, 1, 'the load error is reported once');
    my $name = Math::RiceMath::Blackhole::Loader::library_name($^O);
    mkdir File::Spec->catdir($dir, 'debug') or die "cannot create debug: $!";
    my $debug = File::Spec->catfile($dir, 'debug', $name);
    open my $dfh, '>', $debug or die "cannot create $debug: $!";
    close $dfh or die "cannot close $debug: $!";
    is(Math::RiceMath::Blackhole::Loader::find(), $debug, 'repository target is the final fallback');
    mkdir File::Spec->catdir($dir, 'release') or die "cannot create release: $!";
    my $release = File::Spec->catfile($dir, 'release', $name);
    open my $rfh, '>', $release or die "cannot create $release: $!";
    close $rfh or die "cannot close $release: $!";
    is(Math::RiceMath::Blackhole::Loader::find(), $release, 'release comes before debug');
}
is(Math::RiceMath::Blackhole::Loader::library_name('linux'),   'libricemath_blackhole_capi.so',    'Linux name');
is(Math::RiceMath::Blackhole::Loader::library_name('darwin'),  'libricemath_blackhole_capi.dylib', 'macOS name');
is(Math::RiceMath::Blackhole::Loader::library_name('MSWin32'), 'ricemath_blackhole_capi.dll',      'Windows name');
done_testing;
