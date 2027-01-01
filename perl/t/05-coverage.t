use strict;
use warnings;
use Test::More;
use FindBin;
use lib "$FindBin::Bin/lib";
use File::Spec;
use RmbTest qw( repo_root require_repo header_functions );
use Math::RiceMath::Blackhole ':all';

require_repo('capi');

# Reads the names from the C header. Each function and each form (plain, _u, _propagate) must be in perl/,
# or perl/README.md names it with a reason.
sub readme_text {
    my $path = File::Spec->catfile(repo_root(), 'perl', 'README.md');
    open my $fh, '<', $path or die "cannot read $path: $!";
    local $/ = undef;
    my $text = <$fh>;
    close $fh or die "cannot close $path: $!";
    return $text;
}

# $have: {name => {plain, u, propagate}} of what perl/ has. Returns the list of missing "name form" texts.
sub missing_forms {
    my ($header, $have, $readme) = @_;
    my @missing;
    for my $name (sort keys %{$header}) {
        for my $form (sort keys %{$header->{$name}}) {
            next if $form eq 'with';                           # the plain form with settings is the plain form
            next if $have->{$name} && $have->{$name}{$form};
            my $reason = $readme =~ /^- `\Q$name\E` \(\Q$form\E\): (?!not written yet)\S.*$/m;
            push @missing, "$name ($form)" unless $reason;
        }
    }
    return @missing;
}

my $header = header_functions();
cmp_ok(scalar keys %{$header}, '>', 0, 'the header has functions');

my %have;
for my $name (keys %Math::RiceMath::Blackhole::FN) {
    my $defined = Math::RiceMath::Blackhole->can($name);
    $have{$name} = {plain => $defined, u => $defined, propagate => $defined};
}
my @gone = missing_forms($header, \%have, readme_text());
is_deeply(\@gone, [], 'perl/ has each function and each form of the header');

# A copy of the table without one function: the check fails and names it.
my ($victim) = sort keys %have;
my %copy = %have;
delete $copy{$victim};
my @missing = missing_forms($header, \%copy, readme_text());
ok(scalar @missing,                             'a copy without one function fails');
ok((grep { index($_, $victim) == 0 } @missing), "the failure names $victim");

# "not written yet" is not a reason.
my %victim_header = ($victim => $header->{$victim});
my @bad           = missing_forms(\%victim_header, \%copy, "- `$victim` (plain): not written yet\n");
ok((grep { index($_, $victim) == 0 } @bad), 'not written yet is not a reason');
my @ok = missing_forms(\%victim_header, \%copy,
    "- `$victim` (plain): needs a file system\n- `$victim` (u): the same\n- `$victim` (propagate): the same\n");
ok(!(grep { index($_, $victim) == 0 } @ok), 'a README line with a reason is accepted');

# Each deferred C number form needs its own reason, even when its plain function exists.
my %number_forms;
for my $name (keys %{$header}) {
    if ($name =~ /\A(.+)_(?:f32|ratio|i64)\z/ && $header->{$1}) { $number_forms{$name} = $header->{$name} }
}
cmp_ok(scalar keys %number_forms, '>', 0, 'the header has deferred C number forms');
my @unexplained = missing_forms(\%number_forms, \%have, '');
is(scalar @unexplained, scalar keys %number_forms, 'each deferred C number form requires a reason');
my @explained = missing_forms(\%number_forms, \%have, readme_text());
is_deeply(\@explained, [], 'the generated README explains every deferred C number form');
my ($number_victim) = sort keys %number_forms;
my $without_reason = readme_text();
$without_reason =~ s/^- `\Q$number_victim\E` \(plain\): .*\n//m;
my @lost_reason = missing_forms(\%number_forms, \%have, $without_reason);
is_deeply(\@lost_reason, ["$number_victim (plain)"], 'a removed reason names the deferred C number form');

# Each function of perl/ is a function of the header.
my @extra = grep { !$header->{$_} } sort keys %have;
is_deeply(\@extra, [], 'perl/ has no function that the header does not have');
done_testing;
