# C archives: Windows ARM and processor levels

No public library signatures or settings change. The release matrix has six baseline targets and
four optional processor-level archives: Linux and Windows x86-64, each at v3 and v4.
Baseline archive filenames are unchanged. Each optional archive disables FMA and carries its level
in its filename. Windows ARM selects the ARM64 MSVC tools.

The release job builds a baseline C library independently, then replays the generated fixture inputs
through that library and the staged shared library. Status codes and output bits must match exactly.
The processor probe is compiled with baseline flags and checks runtime instruction availability.
Unsupported levels are built and packed without executing their libraries; release notes name them.
Local Linux release builds at both v3 and v4 matched baseline statuses and result bits for all
1,103 generated fixture rows (zero differing bits). The local gate also exercises the replay
against the baseline shared library. Cross-platform release jobs
provide the measurements for each target and optional level; no cross-platform accuracy is claimed
from the local gate alone.

This task leaves other language distributions at their existing baseline targets and adds no SIMD
feature, public API, calibration or numerical formula.
