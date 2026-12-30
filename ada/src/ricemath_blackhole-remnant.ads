with Ricemath_Blackhole.Settings;

--  Remnant of a black-hole merger: final spin, final mass fraction, recoil speed and the quasinormal mode
--  of the remnant. Same names, units, ranges and errors as the Rust module `remnant`. An angle is in
--  radians. A mode is a calibration set given by its key (for example "berti06_l2_m2_n0"); an unknown key
--  gives the status Unknown_Set and the argument mode_key. A bad input gives a Real_Result with the status,
--  the argument and the reason. The plain form uses Default_Settings; the `_With` form takes the settings
--  of the caller.
package Ricemath_Blackhole.Remnant is

   use Ricemath_Blackhole.Settings;

   function Remnant_Final_Spin_Aligned (Mass_Ratio, Spin1_Parallel, Spin2_Parallel : Real) return Real_Result;
   function Remnant_Final_Spin_Aligned_With
     (S : Settings_Type; Mass_Ratio, Spin1_Parallel, Spin2_Parallel : Real) return Real_Result;

   function Remnant_Final_Spin
     (Mass_Ratio, Spin1, Spin2, Tilt1_Rad, Tilt2_Rad, Delta_Phi_Rad : Real) return Real_Result;
   function Remnant_Final_Spin_With
     (S : Settings_Type; Mass_Ratio, Spin1, Spin2, Tilt1_Rad, Tilt2_Rad, Delta_Phi_Rad : Real) return Real_Result;

   function Remnant_Final_Mass_Fraction (Mass_Ratio, Spin1_Parallel, Spin2_Parallel : Real) return Real_Result;
   function Remnant_Final_Mass_Fraction_With
     (S : Settings_Type; Mass_Ratio, Spin1_Parallel, Spin2_Parallel : Real) return Real_Result;

   function Remnant_Recoil_Speed_Km_S
     (Mass_Ratio, Spin1, Spin2, Tilt1_Rad, Tilt2_Rad, Delta_Phi_Rad, Phase_Rad : Real) return Real_Result;
   function Remnant_Recoil_Speed_Km_S_With
     (S : Settings_Type; Mass_Ratio, Spin1, Spin2, Tilt1_Rad, Tilt2_Rad, Delta_Phi_Rad, Phase_Rad : Real)
      return Real_Result;

   function Remnant_Qnm_Frequency_Hz
     (Mode_Key : String; Mass_Final_Msun, Spin_Final : Real) return Real_Result;
   function Remnant_Qnm_Frequency_Hz_With
     (S : Settings_Type; Mode_Key : String; Mass_Final_Msun, Spin_Final : Real) return Real_Result;

   function Remnant_Qnm_Quality_Factor (Mode_Key : String; Spin_Final : Real) return Real_Result;

end Ricemath_Blackhole.Remnant;
