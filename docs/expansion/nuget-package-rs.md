# NuGet package

The package `RiceMath.Blackhole` keeps the `Ricemath.Blackhole` namespace and assembly.
There are no new mathematical signatures or settings. Native files are supplied for
Linux x64 and ARM64, macOS x64 and ARM64, and Windows x64.

`csharp/pack.sh` checks package metadata and exact native-file bytes, then restores
from its local package directory with a fresh cache and no native-library variable.
It runs the existing C# tests, including reference replay at the existing relative
tolerance of 1e-6, uncertainty, configuration, errors, threads, coverage and the README example.

The workflow assembles all five native files and replays the package on each runner.
It uploads an artifact and does not publish. Local validation covers Linux x64;
the other runners and the full repository gate are left to CI and merge tests.
