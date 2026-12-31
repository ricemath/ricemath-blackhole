use strict;
use warnings;
use Test::More;
use FindBin;
use lib "$FindBin::Bin/lib";
use File::Spec;
use File::Temp qw( tempdir );
use RmbTest    qw( repo_root require_repo read_tsv );
use Math::RiceMath::Blackhole ':all';

require_repo('spec');

sub unescape {
    my ($x) = @_;
    $x =~ s/\\n/\n/g;
    $x =~ s/\\r/\r/g;
    $x =~ s/\\t/\t/g;
    return $x;
}

my @cases =
    grep { @{$_} >= 4 && $_->[0] !~ /\A#/ } read_tsv(File::Spec->catfile(repo_root(), 'spec', 'config_cases.tsv'));
cmp_ok(scalar @cases, '>', 30, 'cases found');
for my $case (@cases) {
    my ($id, $form, $text, $expect, $checks) = @{$case};
    $text = unescape($text);
    my $s0 = Math::RiceMath::Blackhole::_default_block();
    my ($s, $applied);
    my $err;
    ($s, $applied) = eval { Math::RiceMath::Blackhole::_apply_text($s0, $text, $form) };
    if (!defined $s) { $err = $@; $s = $s0 }
    my @e = split / /, $expect;

    if ($e[0] eq 'ok') {
        ok(!$err, "$id: no error") or diag "$err";
        is($applied, $e[1], "$id: applied");
    }
    else {
        isa_ok($err, 'Math::RiceMath::Blackhole::Error', $id);
        is($err->kind, $e[1], "$id: kind") if $err;
        is($err->line, $e[2], "$id: line") if $err;
    }
    for my $pair (grep { length } split /;/, $checks // q{}) {
        my ($k,      $v)       = split /=/, $pair, 2;
        my ($want_v, $want_sd) = split / /, $v;
        my ($got_v,  $got_sd)  = settings_get($s, $k);
        cmp_ok(abs($got_v - $want_v),   '<=', 1e-12 * abs($want_v),           "$id: $k value");
        cmp_ok(abs($got_sd - $want_sd), '<=', 1e-12 * abs($want_sd) + 1e-300, "$id: $k std_dev");
    }
}

# The calls of the settings API.
my $default = settings();
my ($g, $gsd) = settings_get($default, 'constants.speed_of_light');
is($g, 299792458, 'default speed of light');
my $other = settings('constants.speed_of_light' => 3e8);
is((settings_get($other,     'constants.speed_of_light'))[0], 3e8,       'settings with a key');
is((settings_get(settings(), 'constants.speed_of_light'))[0], 299792458, 'a copy: the default is not changed');
isnt(kerr_gravitational_radius(1, {settings => $other}), kerr_gravitational_radius(1), 'settings change a result');
is(
    kerr_gravitational_radius(1, {settings => {'constants.speed_of_light' => 3e8}}),
    kerr_gravitational_radius(1, {settings => $other}),
    'a hash of keys'
);
my $with_sd = settings_set($default, 'constants.speed_of_light' => [3e8, 5]);
is((settings_get($with_sd, 'constants.speed_of_light'))[1], 5, 'value with a standard deviation');
ok(!eval { settings_set($default, 'constants.gravity' => 1); 1 }, 'unknown key');
is($@->kind, 'UnknownKey', 'kind of an unknown key');

my $yaml = settings_yaml($other);
like($yaml, qr/speed_of_light/, 'yaml has the key');
my $dir  = tempdir(CLEANUP => 1);
my $file = File::Spec->catfile($dir, 'c.yaml');
open my $fh, '>', $file or die "cannot write $file: $!";
print {$fh} $yaml;
close $fh or die "cannot close $file: $!";
my $back = settings_from_file($file);
is(settings_fingerprint($back), settings_fingerprint($other), 'yaml round trip');
ok(!eval { settings_from_file(File::Spec->catfile($dir, 'none.yaml')); 1 }, 'missing file');

my $env = settings_from_env({RICEMATH_BLACKHOLE_CONSTANTS__SPEED_OF_LIGHT => '3e8', OTHER => 'x'});
is((settings_get($env, 'constants.speed_of_light'))[0], 3e8, 'settings from variables');

my $rows = describe_settings();
cmp_ok(scalar @{$rows}, '>', 5, 'describe gives rows');
ok((grep { $_->{key} eq 'electron_mean_molecular_weight' && defined $_->{value} } @{$rows}), 'describe row');

my $saved = settings();
set_default_settings($other);
is((settings_get(settings(), 'constants.speed_of_light'))[0], 3e8, 'set the default');
set_default_settings($saved);
ok(!eval { set_default_settings('x'); 1 }, 'default must be a settings object');
done_testing;
