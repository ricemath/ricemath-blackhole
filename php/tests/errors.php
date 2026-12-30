<?php

declare(strict_types=1);

// Errors and uncertain results.

require __DIR__ . '/check.php';

use RiceMath\Blackhole\Blackhole;
use RiceMath\Blackhole\Kind;
use RiceMath\Blackhole\Measured;
use RiceMath\Blackhole\Settings;
use RiceMath\Blackhole\WarningKind;

$n = 0;
$e = error_of(static fn() => Blackhole::kerr_isco_radius_rg(2.0));
require_ok($e !== null && $e->kind === Kind::OutOfRange && $e->argument === 'spin', 'OutOfRange spin');
require_ok($e->reason !== '' && str_contains($e->getMessage(), 'OutOfRange'), 'the reason and the message');
$n++;

$e = error_of(static fn() => Blackhole::kerr_isco_radius_rg(NAN));
require_ok($e !== null && $e->kind === Kind::OutOfRange, 'a NaN input is refused');
$n++;

$e = error_of(static fn() => Blackhole::kerr_isco_radius_rg_u(new Measured(0.5, -1.0)));
require_ok($e !== null && $e->kind === Kind::BadStdDev, 'BadStdDev for a negative deviation');
$n++;

$e = error_of(static fn() => Blackhole::kerr_isco_radius_rg_propagate([0.5], [0.01], [[2.0]]));
require_ok($e !== null && $e->kind === Kind::BadCorrelation, 'BadCorrelation');
$n++;

$e = error_of(static fn() => Blackhole::kerr_isco_radius_rg_propagate([0.5, 0.1], [0.01], null));
require_ok($e !== null && $e->kind === Kind::BadArgument, 'wrong length of values');
$n++;

$e = error_of(static fn() => Blackhole::batch_horizon_radius_rg([0.0, 5.0]));
require_ok($e !== null && $e->kind === Kind::OutOfRange, 'a wrong element in a batch call');
$n++;

$settings = Settings::defaults();
$e = error_of(static fn() => $settings->get('no_such_key'));
require_ok($e !== null && $e->kind === Kind::UnknownKey, 'UnknownKey');
$n++;

$e = error_of(static fn() => $settings->applyYaml("blackhole:\n  a: [\n"));
require_ok($e !== null && $e->textLine >= 1, 'a bad YAML text gives the line');
$n++;

// A call that fails changes nothing: the next call still works.
require_ok(abs(Blackhole::kerr_isco_radius_rg(0.0) - 6.0) < 1e-12, 'isco radius of a spin 0 hole is 6');
$n++;

// Uncertain results.
$r = Blackhole::kerr_isco_radius_rg_u(new Measured(0.5, 0.01));
require_ok($r->stdDev > 0 && $r->value === Blackhole::kerr_isco_radius_rg(0.5), 'the _u value is the plain value');
require_ok($r->measured()->stdDev === $r->stdDev, 'measured() keeps the deviation');
$p = Blackhole::kerr_isco_radius_rg_propagate([0.5], [0.01], [[1.0]]);
require_ok(count($p->gradient ?? []) === 1 && abs($p->stdDev - $r->stdDev) < 1e-12, 'propagate and _u agree');
$n += 3;

// The _with form with the default settings gives the plain value.
$a = Blackhole::kerr_gravitational_radius_with($settings, 4.0e6);
require_ok($a === Blackhole::kerr_gravitational_radius(4.0e6), 'the _with form with the default settings');
$key = "constants.gravitational_constant";
$was = $settings->get($key);
$settings->set($key, $was->value, $was->stdDev);
require_ok($settings->get($key)->value === $was->value, 'set and get of one setting');
$n++;
$n++;

// A batch call gives the bits of the plain function.
$spins = [0.0, 0.5, 0.9];
$out = Blackhole::batch_isco_radius_rg($spins);
foreach ($spins as $i => $spin) {
    require_ok($out[$i] === Blackhole::kerr_isco_radius_rg($spin), "batch element $i");
}
$n += 3;
require_ok(WarningKind::from(1) === WarningKind::NearLimit, 'warning kind 1');
finish('errors', $n + 1);
