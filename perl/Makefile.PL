use 5.020;
use strict;
use warnings;
use ExtUtils::MakeMaker;

WriteMakefile(
    NAME             => 'Math::RiceMath::Blackhole',
    VERSION_FROM     => 'lib/Math/RiceMath/Blackhole.pm',
    ABSTRACT         => 'Black hole functions over the ricemath C library',
    AUTHOR           => 'Kevin J. Rice <info@ricemath.com>',
    LICENSE          => 'mit',
    MIN_PERL_VERSION => '5.020',
    PREREQ_PM        => {'FFI::Platypus' => '2.00', 'FFI::CheckLib' => 0},
    TEST_REQUIRES    => {'Test::More'    => 0,      'File::Temp'    => 0},
    META_MERGE       => {
        'meta-spec' => {version => 2},
        # MakeMaker supplies mit from LICENSE; merge the alternate licence.
        license   => ['apache_2_0'],
        resources => {
            homepage   => 'https://ricemath.com',
            repository => {
                type => 'git',
                url  => 'https://github.com/ricemath/ricemath-blackhole.git',
                web  => 'https://github.com/ricemath/ricemath-blackhole',
            },
            bugtracker => {web => 'https://github.com/ricemath/ricemath-blackhole/issues'},
        },
    },
    test => {TESTS => 't/*.t'},
);
