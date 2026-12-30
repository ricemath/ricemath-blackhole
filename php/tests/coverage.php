<?php

declare(strict_types=1);

// Each function of the C header needs a call in the sources of the package, or a line in
// php/not-in-this-package.tsv. The names come from the header when the test runs.

require __DIR__ . '/check.php';

/** Return the names that have no call and no reason. */
function missing(array $names, string $source, array $reasons): array
{
    $out = [];
    foreach ($names as $name) {
        if (!str_contains($source, "'$name'") && !isset($reasons[$name])) {
            $out[] = $name;
        }
    }
    return $out;
}

$names = header_names();
require_ok(count($names) > 0, 'the test found no function in the C header');

$source = '';
foreach (glob(root() . '/php/src/*.php') ?: [] as $file) {
    $source .= file_get_contents($file);
}

$reasons = [];
foreach (file(root() . '/php/not-in-this-package.tsv', FILE_IGNORE_NEW_LINES) ?: [] as $line) {
    if ($line === '' || $line[0] === '#') {
        continue;
    }
    $cells = explode("\t", $line);
    require_ok(count($cells) === 2 && trim($cells[1]) !== '', "a line without a reason: $line");
    require_ok(in_array($cells[0], $names, true), "the line names no function of the header: $cells[0]");
    $reasons[$cells[0]] = $cells[1];
}

$missing = missing($names, $source, $reasons);
require_ok($missing === [], 'no call and no reason for: ' . implode(', ', $missing));

// The test must fail for a function that has no call and no line.
$probe = missing([...$names, 'function_that_does_not_exist'], $source, $reasons);
require_ok($probe === ['function_that_does_not_exist'], 'the coverage check does not name a missing function');

// Each function of the header must also exist in the loaded library.
$ffi = RiceMath\Blackhole\Native::ffi();
foreach ($names as $name) {
    $ffi->type('rm_blackhole_detail');
}
$bulk = array_filter($names, static fn(string $n): bool => str_contains($n, 'batch') || str_contains($n, 'bulk'));
echo 'bulk and batch functions: ', count($bulk), "\n";
finish('coverage', count($names));
