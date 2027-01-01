package Math::RiceMath::Blackhole;
use strict;
use warnings;

our $VERSION = 'v0.1.0';

use Carp ();
use Exporter 'import';
use FFI::Platypus 2.00;
use FFI::Platypus::Buffer qw( scalar_to_pointer buffer_to_scalar );
use Math::RiceMath::Blackhole::Error;
use Math::RiceMath::Blackhole::Loader;
use Math::RiceMath::Blackhole::Settings;
use Math::RiceMath::Blackhole::Uncertain;

use Math::RiceMath::Blackhole::Measured;

my %KIND = (
    1  => 'NullPointer',
    2  => 'Internal',
    3  => 'BadArgument',
    4  => 'BufferTooSmall',
    10 => 'OutOfRange',
    11 => 'NotFinite',
    20 => 'BadStdDev',
    21 => 'BadCorrelation',
    22 => 'Unavailable',
    30 => 'UnknownKey',
    31 => 'UnknownSet',
    32 => 'BadNumber',
    33 => 'OutOfRange',
    34 => 'NegativeStdDev',
    35 => 'BadSyntax',
    36 => 'TooDeep',
    37 => 'DuplicateKey',
    38 => 'DuplicateSection',
    39 => 'NotSupported',
);
my @WARNING     = (undef, 'NEAR_LIMIT', 'OUTSIDE_CALIBRATION');
my $ENV_PREFIX  = 'RICEMATH_BLACKHOLE_';
my $DETAIL_SIZE = 56;

# %FN is filled by Math::RiceMath::Blackhole::Functions (written by tools/gen_perl.py).
our %FN;
our %BATCH;
our @EXPORT_OK;
our %EXPORT_TAGS;

my $ffi = FFI::Platypus->new(api => 2, lib => [Math::RiceMath::Blackhole::Loader::find()]);
my %fn_cache;

sub _fn {
    my ($name, @types) = @_;
    my $key = join ' ', $name, @types;
    return $fn_cache{$key} //= $ffi->function("rm_blackhole_$name" => \@types => 'sint32');
}

sub _ptr { return scalar_to_pointer($_[0]) }

sub _text {
    my ($ptr, $len) = @_;
    return q{} unless $ptr && $len;
    return buffer_to_scalar($ptr, $len);
}

sub _fail {
    my ($status, $detail, %extra) = @_;
    my (undef, $arg_p, $arg_n, $why_p, $why_n, $line) = unpack 'l x4 Q Q Q Q L', $detail;
    Math::RiceMath::Blackhole::Error->throw(
        kind     => $KIND{$status} // "Status$status",
        argument => _text($arg_p, $arg_n),
        reason   => _text($why_p, $why_n),
        line     => $line,
        %extra,
    );
    return;
}

sub _check {
    my ($status, $detail) = @_;
    _fail($status, $detail) if $status != 0;
    return $status;
}

sub _bad {
    my ($argument, $reason) = @_;
    Math::RiceMath::Blackhole::Error->throw(
        kind     => 'BadArgument',
        argument => $argument,
        reason   => $reason
    );
    return;
}

# ---- settings -------------------------------------------------------------

sub _settings_size {
    my $buf = pack 'Q', 0;
    _fn('settings_size', 'opaque')->call(_ptr($buf));
    return unpack 'Q', $buf;
}

sub _default_block {
    my $bytes = "\0" x _settings_size();
    my $d     = "\0" x $DETAIL_SIZE;
    _check(_fn('settings_default', 'opaque', 'opaque')->call(_ptr($bytes), _ptr($d)), $d);
    return Math::RiceMath::Blackhole::Settings->new($bytes);
}

sub _read_file {
    my ($path) = @_;
    open my $fh, '<:raw',
        $path
        or Math::RiceMath::Blackhole::Error->throw(
        kind     => 'Io',
        argument => 'file',
        reason   => "cannot read the file $path"
        );
    local $/ = undef;
    my $text = <$fh>;
    close $fh or _bad('file', "cannot read the file $path");
    return $text;
}

# Applies YAML text to a copy of $s. Returns ( settings, applied ).
sub _apply_text {
    my ($s, $text, $form) = @_;
    my $copy    = $s->clone;
    my $applied = pack 'Q', 0;
    my $d       = "\0" x $DETAIL_SIZE;
    my $name    = $form eq 'yaml' ? 'settings_apply_yaml' : 'settings_apply_env_text';
    my $bytes   = $text;
    utf8::encode($bytes) if utf8::is_utf8($bytes);
    my $st = _fn($name, qw( opaque opaque size_t opaque opaque ))
        ->call(_ptr($copy->{bytes}), _ptr($bytes), length $bytes, _ptr($applied), _ptr($d));
    _check($st, $d);
    return ($copy, unpack 'Q', $applied);
}

sub _apply_env {
    my ($s, $environ) = @_;
    $environ //= \%ENV;
    my @names = grep { index($_, $ENV_PREFIX) == 0 } keys %{$environ};
    # A value before its _SD, a set before its coefficients.
    @names = sort {
               ($a =~ /_SD\z/ ? 1 : 0)        <=> ($b =~ /_SD\z/ ? 1 : 0)
            || (index($a, '__') >= 0 ? 1 : 0) <=> (index($b, '__') >= 0 ? 1 : 0)
            || $a                             cmp $b
    } @names;
    for my $name (@names) {
        my $copy = $s->clone;
        my $nb   = $name;
        my $vb   = $environ->{$name};
        utf8::encode($vb) if utf8::is_utf8($vb);
        my $used = pack 'l', 0;
        my $d    = "\0" x $DETAIL_SIZE;
        my $st   = _fn('settings_apply_env_var', qw( opaque opaque size_t opaque size_t opaque opaque ))
            ->call(_ptr($copy->{bytes}), _ptr($nb), length $nb, _ptr($vb), length $vb, _ptr($used), _ptr($d));
        _fail($st, $d, argument => $name) if $st != 0;
        $s = $copy;
    }
    return $s;
}

my $DEFAULT;

sub _init_default {
    my $s      = _default_block();
    my $config = $ENV{RICEMATH_CONFIG};
    if (defined $config && length $config) {
        ($s) = _apply_text($s, _read_file($config), 'yaml');
    }
    $DEFAULT = _apply_env($s, \%ENV);
    return;
}

sub _resolve {
    my ($settings) = @_;
    return $DEFAULT unless defined $settings;
    return $settings if ref $settings && eval { $settings->isa('Math::RiceMath::Blackhole::Settings') };
    return settings_set($DEFAULT, %{$settings}) if ref $settings eq 'HASH';
    _bad('settings', 'must be undef, a settings object or a hash of keys');
    return;
}

sub settings {
    my (%keys) = @_;
    return %keys ? settings_set($DEFAULT, %keys) : $DEFAULT->clone;
}

sub settings_from_file {
    my ($path) = @_;
    my ($s)    = _apply_text(_default_block(), _read_file($path), 'yaml');
    return $s;
}

sub settings_from_env {
    my ($environ) = @_;
    return _apply_env(_default_block(), $environ);
}

sub set_default_settings {
    my ($s) = @_;
    _bad('settings', 'must be a settings object')
        unless ref $s && eval { $s->isa('Math::RiceMath::Blackhole::Settings') };
    $DEFAULT = $s->clone;
    return $s;
}

sub settings_set {
    my ($s, @pairs) = @_;
    my $copy = $s->clone;
    while (@pairs) {
        my ($key, $value) = splice @pairs, 0, 2;
        my $kb = $key;
        my $d  = "\0" x $DETAIL_SIZE;
        my $st;
        if (!ref $value && defined $value && $value !~ /\A\s*[-+0-9.]/) {
            my $vb = $value;
            $st = _fn('settings_set_named', qw( opaque opaque size_t opaque size_t opaque ))
                ->call(_ptr($copy->{bytes}), _ptr($kb), length $kb, _ptr($vb), length $vb, _ptr($d));
        }
        else {
            my ($v, $sd) = ref $value eq 'ARRAY' ? @{$value} : ($value, 0);
            $st = _fn('settings_set', qw( opaque opaque size_t double double opaque ))
                ->call(_ptr($copy->{bytes}), _ptr($kb), length $kb, $v + 0, ($sd // 0) + 0, _ptr($d));
        }
        _check($st, $d);
    }
    return $copy;
}

# A fraction is passed as integers to the core, without decimal conversion in Perl.
sub settings_set_fraction {
    my ($s, $key, $num, $den) = @_;
    my $copy = $s->clone;
    my $kb   = $key;
    my $d    = "\0" x $DETAIL_SIZE;
    _check(
        _fn('settings_set_fraction', qw( opaque opaque size_t sint64 sint64 opaque ))
            ->call(_ptr($copy->{bytes}), _ptr($kb), length $kb, $num, $den, _ptr($d)),
        $d
    );
    return $copy;
}

sub settings_validate {
    my ($settings) = @_;
    my $s          = _resolve($settings);
    my $d          = "\0" x $DETAIL_SIZE;
    _check(_fn('settings_validate', qw( opaque opaque ))->call(_ptr($s->{bytes}), _ptr($d)), $d);
    return 1;
}

sub settings_get {
    my ($s, $key) = @_;
    my $kb  = $key;
    my $out = "\0" x 16;
    my $d   = "\0" x $DETAIL_SIZE;
    _check(
        _fn('settings_get', qw( opaque opaque size_t opaque opaque ))
            ->call(_ptr($s->{bytes}), _ptr($kb), length $kb, _ptr($out), _ptr($d)),
        $d
    );
    return unpack 'd d', $out;
}

sub settings_yaml {
    my ($settings) = @_;
    my $s          = _resolve($settings);
    my $cap        = 16384;
    for (1 .. 2) {
        my $buf    = "\0" x $cap;
        my $needed = pack 'Q', 0;
        my $d      = "\0" x $DETAIL_SIZE;
        my $st     = _fn('settings_yaml', qw( opaque opaque size_t opaque opaque ))
            ->call(_ptr($s->{bytes}), _ptr($buf), $cap, _ptr($needed), _ptr($d));
        if ($st == 4) { $cap = unpack 'Q', $needed; next }
        _check($st, $d);
        return substr $buf, 0, unpack 'Q', $needed;
    }
    return _bad('settings', 'text does not fit');
}

sub settings_fingerprint {
    my ($s) = @_;
    my $out = pack 'Q', 0;
    my $d   = "\0" x $DETAIL_SIZE;
    _check(_fn('settings_fingerprint', qw( opaque opaque opaque ))->call(_ptr($s->{bytes}), _ptr($out), _ptr($d)), $d);
    return unpack 'Q', $out;
}

# Returns an array reference of hashes: key, value, std_dev, unit, citation, locator, text.
sub describe_settings {
    my ($settings) = @_;
    my $s          = _resolve($settings);
    my $cnt        = pack 'Q', 0;
    _fn('settings_info_count', 'opaque')->call(_ptr($cnt));
    my @rows;
    for my $i (0 .. (unpack 'Q', $cnt) - 1) {
        my $info = "\0" x 88;
        my $d    = "\0" x $DETAIL_SIZE;
        _check(_fn('settings_info', qw( size_t opaque opaque ))->call($i, _ptr($info), _ptr($d)), $d);
        my @f = unpack 'Q Q Q Q Q Q Q Q Q Q', $info;
        my %row;
        @row{qw( key unit citation locator text )} = map { _text($f[2 * $_], $f[2 * $_ + 1]) } 0 .. 4;
        @row{qw( value std_dev )}                  = eval { settings_get($s, $row{key}) };
        push @rows, \%row;
    }
    return \@rows;
}

# ---- function calls ----------------------------------------------------------

# Keep packed input and output buffers alive until the C call has returned.
sub _invoke_batch {
    my ($name, @args) = @_;
    my $opts = ref $args[-1] eq 'HASH' ? pop @args : {};
    my ($names, $has_s) = @{$BATCH{$name}};
    _bad('arguments', 'expected one array reference for each input') if @args != @{$names};
    my $len;
    my @buffers;
    for my $i (0 .. $#args) {
        _bad($names->[$i], 'must be an array reference') unless ref $args[$i] eq 'ARRAY';
        $len //= scalar @{$args[$i]};
        _bad($names->[$i], 'arrays must have equal lengths') if @{$args[$i]} != $len;
        push @buffers, pack 'd*', @{$args[$i]};
    }
    my (@types, @call);
    my $settings;
    if ($has_s) {
        $settings = _resolve($opts->{settings});
        push @types, 'opaque';
        push @call,  _ptr($settings->{bytes});
    }
    push @types, ('opaque') x @buffers, 'size_t', 'opaque', 'size_t', 'opaque';
    my $out = "\0" x (8 * $len);
    my $d   = "\0" x $DETAIL_SIZE;
    push @call, (map { _ptr($_) } @buffers), $len, _ptr($out), $len, _ptr($d);
    _check(_fn($name, @types)->call(@call), $d);
    return [unpack 'd*', $out];
}

sub _is_uncertain {
    return ref $_[0] && eval { $_[0]->isa('Math::RiceMath::Blackhole::Uncertain') }
}

sub _result {
    my ($res, $gradient) = @_;
    my ($value, $sd, $wk, $wp, $wn) = unpack 'd d l x4 Q Q', $res;
    my $warning = $wk ? {kind => $WARNING[$wk], input => _text($wp, $wn)} : undef;
    return Math::RiceMath::Blackhole::Uncertain->new(
        value    => $value,
        std_dev  => $sd,
        warning  => $warning,
        gradient => $gradient
    );
}

sub _std_devs {
    my ($names, $given, $n) = @_;
    my %sd = map { $_ => 0 } @{$names};
    if (ref $given eq 'HASH') {
        for my $k (keys %{$given}) {
            _bad($k, 'is not an argument of the function') unless exists $sd{$k};
            $sd{$k} = $given->{$k};
        }
    }
    elsif (!ref $given && $n == 1) { $sd{$names->[0]} = $given }
    else                           { _bad('std_dev', 'must be a hash of standard deviations by argument name') }
    return \%sd;
}

sub _invoke {
    my ($name, @args) = @_;
    my $opts = ref $args[-1] eq 'HASH' ? pop @args : {};
    my $meta = $FN{$name} or _bad('function', "unknown function $name");
    my ($names, $mode, $plain_s, $u_s, $p_s) = @{$meta};
    my $n = @{$names};
    my $mode_key;
    $mode_key = shift @args if $mode;
    _bad('arguments', "expected $n numbers" . ($mode ? ' after the mode key' : q{}))
        if @args != $n || ($mode && !defined $mode_key);
    my $has_sd = defined $opts->{std_dev} || defined $opts->{correlation} || grep { _is_uncertain($_) } @args;
    my $form   = !$has_sd ? 'plain' : defined $opts->{correlation} ? 'propagate' : 'u';
    my $has_s  = {plain => $plain_s, u => $u_s, propagate => $p_s}->{$form};
    my (@types, @call);

    if ($has_s) {
        push @types, 'opaque';
        push @call,  _ptr(_resolve($opts->{settings})->{bytes});
    }
    my $keep = $mode_key;
    if ($mode) {
        push @types, 'opaque',    'size_t';
        push @call,  _ptr($keep), length $keep;
    }
    my $d      = "\0" x $DETAIL_SIZE;
    my $suffix = $form eq 'plain' ? ($plain_s ? '_with' : q{}) : $form eq 'u' ? '_u' : '_propagate';
    my $cname  = "$name$suffix";
    if ($form eq 'plain') {
        my $out = "\0" x 8;
        push @types, ('double') x $n,        'opaque',   'opaque';
        push @call,  (map { $_ + 0 } @args), _ptr($out), _ptr($d);
        _check(_fn($cname, @types)->call(@call), $d);
        return unpack 'd', $out;
    }
    my @values = map { _is_uncertain($_) ? $_->value : $_ + 0 } @args;
    my $given  = _std_devs($names, $opts->{std_dev}, $n);
    my @sds    = map { _is_uncertain($args[$_]) ? $args[$_]->std_dev : $given->{$names->[$_]} + 0 } 0 .. $n - 1;
    my $res    = "\0" x 40;
    if ($form eq 'u') {
        push @types, ('record(Math::RiceMath::Blackhole::Measured)') x $n, 'opaque', 'opaque';
        push @call,
            (map { Math::RiceMath::Blackhole::Measured->new(value => $values[$_], std_dev => $sds[$_]) } 0 .. $n - 1),
            _ptr($res), _ptr($d);
        _check(_fn($cname, @types)->call(@call), $d);
        return _result($res);
    }
    my $corr = $opts->{correlation};
    _bad('correlation', "must be a $n by $n matrix")
        if ref $corr ne 'ARRAY' || @{$corr} != $n || grep { ref $_ ne 'ARRAY' || @{$_} != $n } @{$corr};
    my $vb = pack 'd*', @values;
    my $sb = pack 'd*', @sds;
    my $cb = pack 'd*', map { @{$_} } @{$corr};
    my $gb = "\0" x (8 * $n);
    push @types, ('opaque') x 6;
    push @call, _ptr($vb), _ptr($sb), _ptr($cb), _ptr($gb), _ptr($res), _ptr($d);
    _check(_fn($cname, @types)->call(@call), $d);
    return _result($res, [unpack 'd*', $gb]);
}

_init_default();
require Math::RiceMath::Blackhole::Functions;

my @SETTINGS_API = qw( settings settings_from_file settings_from_env set_default_settings settings_set
    settings_get settings_yaml settings_fingerprint describe_settings settings_set_fraction settings_validate );
push @EXPORT_OK, @SETTINGS_API, keys %FN, keys %BATCH;
$EXPORT_TAGS{all}      = [@EXPORT_OK];
$EXPORT_TAGS{settings} = [@SETTINGS_API];

1;

__END__

=head1 NAME

Math::RiceMath::Blackhole - black hole functions over the ricemath C library

=head1 SYNOPSIS

    use Math::RiceMath::Blackhole qw( kerr_isco_radius_rg );
    my $r = kerr_isco_radius_rg(0.5);
    my $u = kerr_isco_radius_rg( 0.5, { std_dev => 0.01 } );

=head1 DESCRIPTION

See F<perl/README.md> for the full user page.

=cut
