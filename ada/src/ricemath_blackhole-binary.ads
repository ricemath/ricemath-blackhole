with Ricemath_Blackhole.Settings;

--  Binary evolution by gravitational waves: the chirp mass, the eccentricity enhancement of the radiated
--  power, the merger time and the stellar hardening time. Same names, units, ranges and errors as the Rust
--  module `binary`. A bad input gives a Real_Result with the status, the argument and the reason.
--  The plain form uses Default_Settings; the `_With` form takes the settings of the caller.
package Ricemath_Blackhole.Binary is

   use Ricemath_Blackhole.Settings;

   function Binary_Chirp_Mass_Msun (Mass1_Msun, Mass2_Msun : Real) return Real_Result;

   function Binary_Eccentricity_Enhancement (Eccentricity : Real) return Real_Result;

   function Binary_Merger_Time_Yr (Mass1_Msun, Mass2_Msun, Semi_Major_Axis_Pc, Eccentricity : Real)
      return Real_Result;
   function Binary_Merger_Time_Yr_With
     (S : Settings_Type; Mass1_Msun, Mass2_Msun, Semi_Major_Axis_Pc, Eccentricity : Real) return Real_Result;

   function Binary_Stellar_Hardening_Time_Yr
     (Semi_Major_Axis_Pc, Stellar_Density_Msun_Pc3, Velocity_Dispersion_Km_S, Hardening_Rate : Real)
      return Real_Result;
   function Binary_Stellar_Hardening_Time_Yr_With
     (S : Settings_Type; Semi_Major_Axis_Pc, Stellar_Density_Msun_Pc3, Velocity_Dispersion_Km_S, Hardening_Rate : Real)
      return Real_Result;

end Ricemath_Blackhole.Binary;
