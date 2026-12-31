use strict;
use warnings;
use Test::More;
use FindBin;
use lib "$FindBin::Bin/lib";
use File::Spec;
use RmbTest qw( repo_root );

# The user page has the mark; its first example gives the output that is on the page.
my $path = File::Spec->catfile($FindBin::Bin, File::Spec->updir, 'README.md');
open my $fh, '<', $path or die "cannot read $path: $!";
local $/ = undef;
my $text = <$fh>;
close $fh or die "cannot close $path: $!";

like($text, qr/<!-- user-page -->/, 'the page has the mark');
my ($code) = $text =~ /```perl\n(.*?)```/s;
my ($want) = $text =~ /```text\n(.*?)```/s;
ok(defined $code && defined $want, 'the page has an example and its output');

my $lib = File::Spec->catdir($FindBin::Bin, File::Spec->updir, 'lib');
open my $pipe, '-|', $^X, "-I$lib", '-e', $code or die "cannot run the example: $!";
my $got = do { local $/ = undef; <$pipe> };
close $pipe or fail('the example runs');
is($got, $want, 'the output of the example is the output on the page');
unlike($text, qr/\bnot written yet\b/i, 'no open item on the page');
like($text, qr/cpanm Math::RiceMath::Blackhole/, 'the page gives the CPAN install command');
done_testing;
