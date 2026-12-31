package RmbTest;
use strict;
use warnings;
use Cwd            ();
use File::Basename ();
use File::Spec     ();
use Exporter 'import';

our @EXPORT_OK = qw( repo_root require_repo read_tsv parse_num header_functions );

# The repository root is three folders above this file: perl/t/lib/RmbTest.pm.
sub repo_root {
    return $ENV{RMB_REPO_ROOT} if defined $ENV{RMB_REPO_ROOT} && length $ENV{RMB_REPO_ROOT};
    my $here = File::Basename::dirname(File::Spec->rel2abs(__FILE__));
    return Cwd::abs_path(File::Spec->catdir($here, (File::Spec->updir) x 3));
}

# Archive tests skip only absent repository folders; missing files in present folders still fail.
sub require_repo {
    my ($folder) = @_;
    return if -d File::Spec->catdir(repo_root(), $folder);
    Test::More::plan(skip_all => "repository folder $folder is not in the CPAN archive");
    return;
}

sub read_tsv {
    my ($path) = @_;
    open my $fh, '<', $path or die "cannot read $path: $!";
    my @rows;
    while (my $line = <$fh>) {
        chomp $line;
        push @rows, [split /\t/, $line, -1];
    }
    close $fh or die "cannot close $path: $!";
    return @rows;
}

sub parse_num {
    my ($t) = @_;
    return 9**9**9           if $t eq 'inf';
    return -9**9**9          if $t eq '-inf';
    return 9**9**9 - 9**9**9 if $t eq 'nan';
    return $t + 0;
}

# {module_name => {plain => 1, with => 1, u => 1, propagate => 1}} read from the C header.
sub header_functions {
    my $path = File::Spec->catfile(repo_root(), 'capi', 'include', 'ricemath_blackhole.h');
    open my $fh, '<', $path or die "cannot read $path: $!";
    local $/ = undef;
    my $text = <$fh>;
    close $fh or die "cannot close $path: $!";
    my %found;
    my $modules = qr/(?:accretion|binary|gw|kerr|orbit|remnant|subgrid|tde|winds)/;
    while ($text =~ /^int32_t rm_blackhole_(\w+)\(/mg) {
        my $name = $1;
        next if $name     =~ /\A(?:settings|batch)_/;
        next unless $name =~ /\A$modules\_/;
        my $form = 'plain';
        if ($name =~ s/_(propagate|u|with)\z//) { $form = $1 }
        $found{$name}{$form} = 1;
    }
    return \%found;
}

1;
