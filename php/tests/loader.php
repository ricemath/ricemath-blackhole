<?php

declare(strict_types=1);

// The order of the loader, and the error when no place works.

require __DIR__ . '/check.php';

use RiceMath\Blackhole\Kind;
use RiceMath\Blackhole\Native;

$name = Native::fileName();
putenv('RICEMATH_BLACKHOLE_LIB=/no/such/dir/' . $name);
$list = Native::candidates();
require_ok($list[0] === '/no/such/dir/' . $name, 'the variable is the first place');
require_ok(str_ends_with($list[1], '/php/lib/' . $name), 'the folder php/lib/ is the second place');
require_ok($list[2] === $name, 'the system search is the last place');
putenv('RICEMATH_BLACKHOLE_LIB');
require_ok(count(Native::candidates()) === 2, 'with no variable there are two places');

$e = error_of(static fn() => Native::loadFrom(['/no/such/dir/' . $name, 'libno_such_ricemath_library.so']));
require_ok($e !== null && $e->kind === Kind::LibraryNotFound, 'LibraryNotFound');
require_ok(str_contains($e->reason, '/no/such/dir/' . $name), 'the error names the first place');
require_ok(str_contains($e->reason, 'libno_such_ricemath_library.so'), 'the error names the system name');

$real = getenv('RICEMATH_BLACKHOLE_LIB_TEST');
if (!is_string($real) || $real === '') {
    $real = root() . '/target/release/libricemath_blackhole_capi.so';
}
require_ok(is_file($real), "the library file of the test does not exist: $real");
$ffi = Native::loadFrom(['/no/such/dir/' . $name, $real]);
require_ok($ffi instanceof FFI, 'a later place works when an earlier place fails');
finish('loader', 8);
