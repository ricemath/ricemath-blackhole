<?php

declare(strict_types=1);

// Replays tests/data/*.tsv (the reference data of the other languages) at the tolerance of the Java test.
// The C library has no single precision (float) forms, so all rows run in double.

require __DIR__ . '/check.php';

use RiceMath\Blackhole\Blackhole;

$modules = ['kerr', 'accretion', 'winds', 'subgrid', 'tde', 'binary', 'gw', 'remnant', 'orbit'];

/** Return [method name, takes a mode key, number of float inputs] for a short name, or null. */
function find_method(string $short, array $modules): ?array
{
    foreach ($modules as $module) {
        $name = $module . '_' . $short;
        if (!method_exists(Blackhole::class, $name)) {
            continue;
        }
        $params = (new ReflectionMethod(Blackhole::class, $name))->getParameters();
        $mode = $params !== [] && $params[0]->getName() === 'mode_key';
        foreach ($params as $p) {
            $type = (string) $p->getType();
            if (!in_array($type, ['float', 'string'], true)) {
                return null;
            }
        }
        return [$name, $mode, count($params) - ($mode ? 1 : 0)];
    }
    return null;
}

$count = 0;
$replayed = [];
$files = glob(root() . '/tests/data/*.tsv') ?: [];
sort($files);
foreach ($files as $file) {
    if (basename($file) === 'plain_api.tsv') {
        continue; // the pins of tests/plain_api.rs
    }
    foreach (file($file, FILE_IGNORE_NEW_LINES) ?: [] as $line) {
        $cells = explode("\t", $line);
        if ($cells[0] === 'function' || str_starts_with($cells[0], 'check_')) {
            continue;
        }
        $key = $cells[0];
        $colon = strpos($key, ':');
        $short = $colon === false ? $key : substr($key, 0, $colon);
        $mode = $colon === false ? null : substr($key, $colon + 1);
        $method = find_method($short, $modules);
        if ($method === null) {
            continue;
        }
        [$name, $takesMode, $n] = $method;
        $at = null;
        for ($j = $n + 1; $j < count($cells); $j++) {
            if ($cells[$j] !== '') {
                $at = $j;
                break;
            }
        }
        if ($at === null) {
            continue;
        }
        $in = [];
        for ($i = 0; $i < $n; $i++) {
            $in[] = number($cells[$i + 1]);
        }
        $got = Blackhole::$name(...($takesMode ? [$mode, ...$in] : $in));
        $reference = number($cells[$at]);
        if (is_finite($reference)) {
            require_ok(
                abs($got - $reference) <= 1e-6 * max(abs($reference), 1.0),
                "$key " . json_encode($in) . ": got $got, reference $reference",
            );
        }
        $replayed[$name] = true;
        $count++;
    }
}

// A plain function with no replay data is named here. It is not a failure.
foreach (get_class_methods(Blackhole::class) as $name) {
    $method = new ReflectionMethod(Blackhole::class, $name);
    $plain = true;
    foreach ($method->getParameters() as $p) {
        $plain = $plain && in_array((string) $p->getType(), ['float', 'string'], true);
    }
    if ($plain && !str_starts_with($name, 'batch_') && !isset($replayed[$name])) {
        echo "no replay data: $name (the files of tests/data have no row for this function)\n";
    }
}
require_ok($count > 500, "too few reference rows replayed: $count");
finish('replay', $count);
