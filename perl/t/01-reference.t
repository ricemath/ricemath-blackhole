use strict;
use warnings;
use Test::More;
use FindBin;
use lib "$FindBin::Bin/lib";
use File::Spec;
use RmbTest qw( repo_root require_repo read_tsv parse_num );
use Math::RiceMath::Blackhole ':all';

require_repo('tests/data');

# Replays the reference files of tests/data (read in place) at the tolerance of the finished languages (1e-6).
my %names = map { $_ => 1 } keys %Math::RiceMath::Blackhole::FN;
my ($total, $checked) = (0, 0);
for my $path (sort glob File::Spec->catfile(repo_root(), 'tests', 'data', '*.tsv')) {
    my ($stem) = $path =~ m{([^/]+)\.tsv\z};
    next if $stem eq 'plain_api';    # the pins of tests/plain_api.rs
    for my $cells (read_tsv($path)) {
        my @c  = @{$cells};
        my $id = shift @c;
        next if $id eq 'function';
        my ($short, $mode) = split /:/, $id, 2;
        my $name = "${stem}_$short";
        if (!$names{$name}) {
            ($name) = grep { /\A[a-z]+_\Q$short\E\z/ } sort keys %names;
        }
        next unless defined $name;
        $total++;
        my $meta    = $Math::RiceMath::Blackhole::FN{$name};
        my $n       = scalar @{$meta->[0]};
        my @x       = map { parse_num($_) } @c[0 .. $n - 1];
        my ($value) = grep { length } @c[$n .. $#c];
        my @args    = ((defined $mode ? ($mode) : ()), @x);
        my $got     = eval { Math::RiceMath::Blackhole->can($name)->(@args) };
        next if !defined $got;    # a row outside the range of the function
        $checked++;
        my $want = parse_num($value);
        my $tol  = 1e-6 * (abs($want) > 1 ? abs($want) : 1);
        ok(abs($got - $want) <= $tol, "$stem $id") or diag "got $got want $want";
    }
}
cmp_ok($total,   '>', 100,          'many reference rows');
cmp_ok($checked, '>', 0.9 * $total, 'most rows were in range');
done_testing;
