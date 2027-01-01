use strict;
use warnings;
use Test::More;
use FindBin;
use lib "$FindBin::Bin/lib";
use File::Spec;
use RmbTest qw( repo_root require_repo read_tsv parse_num );
use Math::RiceMath::Blackhole ':all';

require_repo('tests/data');

# Given oracle rows, when each batch call runs, then every result replays its reference value.
my $tested = 0;
for my $name (sort keys %Math::RiceMath::Blackhole::BATCH) {
    my ($names, $has_settings) = @{$Math::RiceMath::Blackhole::BATCH{$name}};
    (my $short = $name) =~ s/\Abatch_//;
    $short =~ s/_with\z//;
    my @rows;
    for my $path (sort glob File::Spec->catfile(repo_root(), 'tests', 'data', '*.tsv')) {
        next if $path =~ /plain_api\.tsv\z/;
        push @rows, grep { $_->[0] eq $short } read_tsv($path);
    }
    cmp_ok(scalar @rows, '>', 0, "$name has oracle rows");
    my $n      = scalar @{$names};
    my @arrays = map {
        my $col = $_;
        [map { parse_num($_->[$col + 1]) } @rows]
    } 0 .. $n - 1;
    my $fn = Math::RiceMath::Blackhole->can($name);
    ok($fn, "$name is exported");
    next unless $fn;
    my @saved = map { [@{$_}] } @arrays;
    my $got   = $fn->(@arrays);
    is(scalar @{$got}, scalar @rows, "$name output length");
    for my $i (0 .. $#rows) {
        my ($text) = grep { length } @{$rows[$i]}[$n + 1 .. $#{$rows[$i]}];
        my $want = parse_num($text);
        # Relative comparison also checks the very small GW values.
        cmp_ok(abs($got->[$i] - $want), '<=', abs($want) * 1e-6, "$name row $i");
    }
    is_deeply(\@arrays,                  \@saved, "$name leaves its inputs unchanged");
    is_deeply($fn->(map { [] } @arrays), [],      "$name accepts empty arrays");
    ok(!eval { $fn->(); 1 }, "$name rejects absent inputs");
    ok(
        !eval {
            $fn->(map { undef } @arrays);
            1;
        },
        "$name rejects non-arrays"
    );
    is($@->kind, 'BadArgument', "$name input error kind");
    if ($n > 1) {
        my @bad = @arrays;
        $bad[-1] = [];
        ok(!eval { $fn->(@bad); 1 }, "$name rejects unequal lengths");
    }
    if ($has_settings) {
        my $s = settings();
        is_deeply($fn->(@arrays, {settings => $s}), $got, "$name explicit settings");
        my $key     = $name eq 'batch_gw_frequency_hz_with' ? 'constants.julian_year' : 'constants.speed_of_light';
        my ($c)     = settings_get($s, $key);
        my $changed = settings_set($s, $key => $c / 2);
        my $other   = $fn->(@arrays, {settings => $changed});
        isnt($other->[0], $got->[0], "$name uses changed settings");
        is_deeply($fn->(@arrays, {settings => {$key => $c / 2}}), $other, "$name accepts a settings hash");
    }
    my @bad = map { [@{$_}] } @arrays;
    $bad[0][0] = parse_num('nan');
    my @before = map { pack 'd*', @{$_} } @bad;
    ok(!eval { $fn->(@bad); 1 }, "$name rejects a nonfinite element");
    my $batch_error = $@;
    my ($scalar)    = grep { /_\Q$short\E\z/ } sort keys %Math::RiceMath::Blackhole::FN;
    my $scalar_fn   = Math::RiceMath::Blackhole->can($scalar);
    eval {
        $scalar_fn->(map { $_->[0] } @bad);
    };
    my $scalar_error = $@;
    is($batch_error->kind, $scalar_error->kind, "$name keeps the scalar error kind");
    is_deeply([map { pack 'd*', @{$_} } @bad], \@before, "$name leaves bad inputs unchanged");
    $tested++;
}
is($tested, 7, 'all seven batch functions replayed');

# Given fraction config cases, when assigned through the fraction API, then C gives the same result or error.
my $fractions = 0;
for my $case (read_tsv(File::Spec->catfile(repo_root(), 'spec', 'config_cases.tsv'))) {
    my ($id, $form, $text, $expect, $checks) = @{$case};
    next unless defined $text && $form eq 'yaml';
    next unless $text =~ /\\n  ([\w.]+): "?(-?\d+)\/(-?\d+)"?\\n\z/;
    my ($key, $num, $den) = ($1, $2, $3);
    my $s      = settings();
    my $before = settings_fingerprint($s);
    my $got    = eval { settings_set_fraction($s, $key, $num, $den) };

    if ($expect =~ /\Aok /) {
        ok($got, "$id fraction accepted");
        my ($pair) = split /;/, $checks;
        my ($check_key, $value)     = split /=/, $pair;
        my ($want,      $want_sd)   = split / /, $value;
        my ($actual,    $actual_sd) = settings_get($got, $check_key);
        is($actual,    $want + 0,    "$id fraction value");
        is($actual_sd, $want_sd + 0, "$id fraction standard deviation");
        ok(settings_validate($got), "$id validates after fraction assignment");
    }
    else {
        my (undef, $kind) = split / /, $expect;
        ok(!$got, "$id fraction rejected");
        is($@->kind, $kind, "$id fraction error kind");
    }
    is(settings_fingerprint($s), $before, "$id original settings unchanged");
    $fractions++;
}
cmp_ok($fractions, '>', 0, 'fraction cases replayed');
ok(settings_validate(), 'default settings validate');
done_testing;
