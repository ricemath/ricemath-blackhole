# Java jar packaging

The Java API signatures and numerical methods are unchanged. Maven coordinates are
`com.ricemath:ricemath-blackhole:0.1.0`, with source and javadoc artifacts.
The jar bundles Linux x86_64/aarch64, macOS x86_64/aarch64 and Windows x86_64 libraries.

The offline jar check reuses the generated oracle fixtures and their existing replay
tolerance. It also runs errors, header coverage, settings, uncertainty, thread and
README example tests from the jar. Platform mapping, override precedence and missing
resource diagnostics have separate Java checks. A Rust regression checks that a
different POM version fails the same checker called by the gate and Maven workflow.

There is no new numerical approximation. The replay checks 789 reference rows at
the existing relative tolerance of 1e-6, with an absolute floor of 1e-6.
The offline check validates this host; the workflow replays the same assembled jar
on all five native runners before publication. Windows aarch64 is not bundled.
