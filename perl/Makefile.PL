use strict;
use warnings;
use ExtUtils::MakeMaker;

WriteMakefile(
    NAME             => 'Math::RiceMath::Blackhole',
    VERSION_FROM     => 'lib/Math/RiceMath/Blackhole.pm',
    ABSTRACT         => 'Black hole functions over the ricemath C library',
    AUTHOR           => 'Kevin J. Rice',
    LICENSE          => 'open_source',
    MIN_PERL_VERSION => '5.020',
    PREREQ_PM        => {'FFI::Platypus' => '2.00'},
    TEST_REQUIRES    => {'Test::More'    => 0, 'File::Temp' => 0},
    test             => {TESTS           => 't/*.t'},
);
