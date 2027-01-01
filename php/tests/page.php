<?php

declare(strict_types=1);

// The page php/README.md: the example runs and has the output of the page; the page lists each function.

require __DIR__ . '/check.php';

$page = (string) file_get_contents(root() . '/php/README.md');
require_ok(str_starts_with($page, '<!-- user-page -->'), 'the mark of the page');
require_ok(!str_contains($page, '<!-- package: in preparation -->'), 'the page is still in preparation');
foreach (['Maven Central', 'NuGet', 'composer require ricemath/'] as $banned) {
    require_ok(!str_contains($page, $banned), "the page says: $banned");
}
require_ok(preg_match('/```php\n(.*?)```/s', $page, $code) === 1, 'the page has no example');
require_ok(preg_match('/```text\n(.*?)```/s', $page, $output) === 1, 'the page has no output of the example');

require_ok(str_contains($page, 'the forms of this language come with its own task'), 'the page must explain deferred C number forms');
foreach (package_names(header_names()) as $name) {
    $base = preg_replace('/_(with|u|propagate)$/', '', $name);
    $listed = str_contains($page, "`Blackhole::$base`") || str_contains($page, "| `$name` |");
    require_ok($listed, "the page has no line for $name");
}

$file = sys_get_temp_dir() . '/ricemath_page_' . getmypid() . '.php';
file_put_contents($file, $code[1]);
$cmd = [PHP_BINARY, '-d', 'ffi.enable=1', '-d', 'error_reporting=-1', '-d', 'display_errors=1', $file];
$process = proc_open($cmd, [1 => ['pipe', 'w'], 2 => ['pipe', 'w']], $pipes, root());
$got = (string) stream_get_contents($pipes[1]);
$errors = (string) stream_get_contents($pipes[2]);
$status = proc_close($process);
unlink($file);
require_ok($status === 0, "the example fails: $got $errors");
require_ok($errors === '' && !str_contains($got, 'Deprecated'), "the example prints a message: $errors");
require_ok($got === $output[1], "the output differs from the page:\n$got");
finish('page example', 1);
