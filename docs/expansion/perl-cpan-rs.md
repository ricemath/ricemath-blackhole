# Perl CPAN archive

The Rust and C signatures are unchanged. The Perl distribution version is v0.1.0,
matching Cargo's 0.1.0 version. Its metadata names both existing licences and the
repository, issue tracker and home page.

Library discovery checks PERLRMATHBLACKHOLE_LIB, optional Alien::RiceMath,
FFI::CheckLib system discovery, then repository release and debug build folders.
The archive includes generated function wrappers, the user page, licence texts,
history and tests. The gate builds the generated files before making the archive
and tests it after unpacking outside the checkout.

Accuracy remains that of the existing C library. Repository reference and settings
replays run with RMB_REPO_ROOT in the Perl gate; those checks skip with a reason
when their repository folders are absent from the archive. The archive runs error,
uncertainty, example, discovery and distribution metadata tests.

The workflow tests the archive before offering a tag-triggered upload through the
cpan environment. Uploads require the owner's existing environment configuration;
this task does not create credentials or publish a release. Alien::RiceMath is an
optional discovery provider and is not supplied by this distribution.
