use strict;
use warnings;
use Test::More;
use Math::RiceMath::Blackhole ':all';

# One invalid input (NaN) for each function: an error object with kind and argument; the process goes on.
my @names = sort keys %Math::RiceMath::Blackhole::FN;
cmp_ok(scalar @names, '>', 50, 'functions found');
my $nan = 9**9**9 - 9**9**9;
for my $name (@names) {
    my $meta = $Math::RiceMath::Blackhole::FN{$name};
    my @args = (($meta->[1] ? ('berti06_l2_m2_n0') : ()), ($nan) x scalar @{$meta->[0]});
    my $f    = Math::RiceMath::Blackhole->can($name);
    my $err  = eval { $f->(@args); 1 } ? undef : $@;
    isa_ok($err, 'Math::RiceMath::Blackhole::Error', $name) or next;
    ok(length $err->kind,     "$name: kind");
    ok(length $err->argument, "$name: argument");
    ok(defined $err->reason,  "$name: reason");
}

my $e = eval { kerr_isco_radius_rg(2); 1 } ? undef : $@;
is($e->kind,     'OutOfRange', 'kind of a spin out of range');
is($e->argument, 'spin',       'argument name');
like("$e", qr/OutOfRange/, 'the text has the kind');
ok(!eval { kerr_isco_radius_rg(); 1 }, 'a missing number is an error');
is($@->kind,               'BadArgument', 'kind of a missing number');
is(kerr_isco_radius_rg(1), 1,             'the process goes on after an error');
done_testing;
