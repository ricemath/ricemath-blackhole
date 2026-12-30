/* Example of the C library: a small catalogue, the batch calls and the status of an error.
   Build: see docs/c-api.md. The gate compares the output with docs/c-api.md. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "ricemath_blackhole.h"

int main(void) {
    enum { N = 4 };
    const double mass_msun[N] = {10.0, 1.0e6, 4.0e6, 6.5e9};
    const double spin[N] = {0.0, 0.5, 0.9, 2.0}; /* the last spin is not valid */
    const double radius_rg[N] = {6.0, 10.0, 8.0, 20.0};
    const char *yaml = "blackhole:\n  constants.julian_year: 3.15576e7\n";
    double isco[N], freq[N];
    size_t size = 0, align = 0, applied = 0, i;
    rm_blackhole_detail d;
    rm_blackhole_settings *s;
    void *block;
    int32_t st;

    if (rm_blackhole_settings_size(&size) || rm_blackhole_settings_align(&align)) return 1;
    block = malloc(size + align);
    if (!block) return 1;
    s = (rm_blackhole_settings *)(((size_t)block + align - 1) / align * align);
    if (rm_blackhole_settings_default(s, NULL)) return 1;
    if (rm_blackhole_settings_apply_yaml(s, (const uint8_t *)yaml, strlen(yaml), &applied, &d)) return 1;
    printf("applied %lu line(s)\n", (unsigned long)applied);

    st = rm_blackhole_batch_isco_radius_rg(spin, 3, isco, 3, &d);
    printf("isco status %d\n", (int)st);
    for (i = 0; i < 3; i++) printf("isco_radius_rg(%.1f) = %.6f\n", spin[i], isco[i]);

    st = rm_blackhole_batch_orbital_frequency_hz_with(s, mass_msun, spin, radius_rg, 3, freq, 3, &d);
    printf("frequency status %d\n", (int)st);
    for (i = 0; i < 3; i++) printf("orbital_frequency_hz(%g) = %.6e\n", mass_msun[i], freq[i]);

    st = rm_blackhole_batch_isco_radius_rg(spin, N, isco, N, &d);
    printf("bad element: status %d, index %lu, isco[3] is %s\n", (int)st, (unsigned long)d.start,
           isco[3] != isco[3] ? "NaN" : "a number");

    st = rm_blackhole_batch_isco_radius_rg(spin, N, isco, 2, &d);
    printf("short buffer: status %d\n", (int)st);

    free(block);
    return 0;
}
