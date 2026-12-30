"""The calibration sets that the library ships. Written by tools/gen_pywrap.py from capi/include/ricemath_blackhole.h. Do not edit."""
from __future__ import annotations

import enum

__all__ = ["CITATIONS", "QNM_MODES", "QnmMode"]

CITATIONS: dict[str, str] = {
    'barausse09_spin_aligned': 'Barausse & Rezzolla 2009 ApJL arXiv:0904.2577',
    'berti06_l2_m0_n0': 'Berti, Cardoso & Will 2006 Phys. Rev. D 73, 064030 arXiv:gr-qc/0512160',
    'berti06_l2_m1_n0': 'Berti, Cardoso & Will 2006 Phys. Rev. D 73, 064030 arXiv:gr-qc/0512160',
    'berti06_l2_m2_n0': 'Berti, Cardoso & Will 2006 Phys. Rev. D 73, 064030 arXiv:gr-qc/0512160',
    'berti06_l2_m2_n1': 'Berti, Cardoso & Will 2006 Phys. Rev. D 73, 064030 arXiv:gr-qc/0512160',
    'berti06_l2_m2_n2': 'Berti, Cardoso & Will 2006 Phys. Rev. D 73, 064030 arXiv:gr-qc/0512160',
    'berti06_l3_m3_n0': 'Berti, Cardoso & Will 2006 Phys. Rev. D 73, 064030 arXiv:gr-qc/0512160',
    'berti06_l4_m4_n0': 'Berti, Cardoso & Will 2006 Phys. Rev. D 73, 064030 arXiv:gr-qc/0512160',
    'bmr12_radiated_energy_equal_mass': 'Barausse, Morozova & Rezzolla 2012 ApJ arXiv:1206.3803',
    'bs09_boost': 'Booth and Schaye 2009 arXiv:0904.2572',
    'bs09_feedback': 'Booth and Schaye 2009 arXiv:0904.2572',
    'dubois12_boost': 'Dubois et al. 2012 arXiv:1108.0110',
    'gerosa_kesden16_kick': 'Gerosa & Kesden 2016 Phys. Rev. D arXiv:1605.01067',
    'mandel21_merger_time_fit': 'Mandel 2021 RNAAS arXiv:2110.09254 (v3)',
    'sdh05_feedback': 'Springel, Di Matteo and Hernquist 2005 arXiv:astro-ph/0411108',
}


class QnmMode(str, enum.Enum):
    """Keys of the quasinormal mode sets of `remnant`."""

    BERTI06_L2_M2_N0 = "berti06_l2_m2_n0"
    BERTI06_L2_M2_N1 = "berti06_l2_m2_n1"
    BERTI06_L2_M2_N2 = "berti06_l2_m2_n2"
    BERTI06_L2_M1_N0 = "berti06_l2_m1_n0"
    BERTI06_L2_M0_N0 = "berti06_l2_m0_n0"
    BERTI06_L3_M3_N0 = "berti06_l3_m3_n0"
    BERTI06_L4_M4_N0 = "berti06_l4_m4_n0"


QNM_MODES = (QnmMode.BERTI06_L2_M2_N0, QnmMode.BERTI06_L2_M2_N1, QnmMode.BERTI06_L2_M2_N2, QnmMode.BERTI06_L2_M1_N0, QnmMode.BERTI06_L2_M0_N0, QnmMode.BERTI06_L3_M3_N0, QnmMode.BERTI06_L4_M4_N0,)
