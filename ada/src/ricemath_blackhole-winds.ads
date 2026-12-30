with Ricemath_Blackhole.Settings;

--  Wind feedback of a black hole: the critical mass of a momentum-driven shell and the speeds of an
--  energy-driven shell. Same names, units, ranges and errors as the Rust module `winds`. A speed is in km/s
--  and a mass is in solar masses. A bad input gives a Real_Result with the status, the argument and the reason.
--  The plain form uses Default_Settings; the `_With` form takes the settings of the caller.
package Ricemath_Blackhole.Winds is

   use Ricemath_Blackhole.Settings;

   function Winds_Momentum_Driven_Critical_Mass_Msun (Velocity_Dispersion_Km_S, Gas_Fraction : Real) return Real_Result;
   function Winds_Momentum_Driven_Critical_Mass_Msun_With
     (S : Settings_Type; Velocity_Dispersion_Km_S, Gas_Fraction : Real) return Real_Result;

   function Winds_Energy_Driven_Shell_Speed_Km_S
     (Velocity_Dispersion_Km_S, Eddington_Ratio, Gas_Fraction_Ratio : Real) return Real_Result;
   function Winds_Energy_Driven_Shell_Speed_Km_S_With
     (S : Settings_Type; Velocity_Dispersion_Km_S, Eddington_Ratio, Gas_Fraction_Ratio : Real) return Real_Result;

   function Winds_Energy_Driven_Outflow_Speed_Km_S
     (Velocity_Dispersion_Km_S, Eddington_Ratio, Gas_Fraction_Ratio, Adiabatic_Index : Real) return Real_Result;
   function Winds_Energy_Driven_Outflow_Speed_Km_S_With
     (S : Settings_Type; Velocity_Dispersion_Km_S, Eddington_Ratio, Gas_Fraction_Ratio, Adiabatic_Index : Real)
      return Real_Result;

end Ricemath_Blackhole.Winds;
