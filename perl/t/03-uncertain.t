use strict;
use warnings;
use Test::More;
use Math::RiceMath::Blackhole ':all';

my $r = kerr_isco_radius_rg(0.5, {std_dev => 0.01});
isa_ok($r, 'Math::RiceMath::Blackhole::Uncertain');
is($r->value, kerr_isco_radius_rg(0.5), 'value of the uncertain form is the plain value');
cmp_ok($r->std_dev, '>', 0, 'standard deviation');
ok(!defined $r->warning, 'no warning');

my $z = kerr_gravitational_radius(1, {std_dev => {mass_msun => 0}});
is($z->std_dev, 0, 'zero standard deviation');

# An uncertain result is an argument of the next call.
my $m = kerr_gravitational_radius(Math::RiceMath::Blackhole::Uncertain->new(value => 1, std_dev => 0.1));
cmp_ok($m->std_dev, '>', 0, 'an Uncertain argument');

# The propagate form: the same result and the gradient.
my $p = kerr_isco_radius_rg(0.5, {std_dev => 0.01, correlation => [[1]]});
cmp_ok(abs($p->std_dev - $r->std_dev), '<', 1e-12, 'propagate agrees with the u form');
is(scalar @{$p->gradient}, 1, 'gradient has one element');

ok(!eval { kerr_gravitational_radius(1, {std_dev => {wrong => 1}}); 1 }, 'unknown argument name');
ok(!eval { kerr_isco_radius_rg(0.5, {std_dev => 0.01, correlation => [[1, 0]]}); 1 }, 'bad matrix');
ok(!eval { kerr_isco_radius_rg(0.5, {std_dev => -1});                            1 }, 'negative standard deviation');
is($@->kind, 'BadStdDev', 'kind of a negative standard deviation');

# Each function with a _u form accepts std_dev.
for my $name (sort keys %Math::RiceMath::Blackhole::FN) {
    my $meta = $Math::RiceMath::Blackhole::FN{$name};
    next if $meta->[1];
    my $f   = Math::RiceMath::Blackhole->can($name);
    my $bad = eval { $f->((0.5) x scalar @{$meta->[0]}, {std_dev => {}}); 1 };
    ok(
        $bad || (ref $@ && $@->isa('Math::RiceMath::Blackhole::Error')),
        "$name: uncertain form runs or gives an error object"
    );
}
done_testing;
