with Ricemath_Blackhole.Settings;

--  Sub-grid recipes of a black hole in a simulation: a capped Bondi rate, a rotation limit, a density boost,
--  thermal feedback and growth. Same names, units, ranges and errors as the Rust module `subgrid`. A bad
--  input gives a Real_Result with the status, the argument and the reason. The plain form uses
--  Default_Settings; the `_With` form takes the settings of the caller.
package Ricemath_Blackhole.Subgrid is

   use Ricemath_Blackhole.Settings;

   function Subgrid_Capped_Bondi_Rate_Msun_Yr
     (Mass_Msun, Density, Sound_Speed, Relative_Speed, Boost_Factor : Real) return Real_Result;
   function Subgrid_Capped_Bondi_Rate_Msun_Yr_With
     (S : Settings_Type; Mass_Msun, Density, Sound_Speed, Relative_Speed, Boost_Factor : Real) return Real_Result;

   function Subgrid_Rotation_Limited_Accretion_Factor
     (Sound_Speed, Rotation_Speed, Viscosity_Parameter : Real) return Real_Result;

   function Subgrid_Density_Boost_Factor (Hydrogen_Density_Cm3 : Real) return Real_Result;
   function Subgrid_Density_Boost_Factor_With (S : Settings_Type; Hydrogen_Density_Cm3 : Real) return Real_Result;

   function Subgrid_Thermal_Feedback_Power_Erg_S (Accretion_Rate_Msun_Yr : Real) return Real_Result;
   function Subgrid_Thermal_Feedback_Power_Erg_S_With
     (S : Settings_Type; Accretion_Rate_Msun_Yr : Real) return Real_Result;

   function Subgrid_Black_Hole_Growth_Rate_Msun_Yr (Accretion_Rate_Msun_Yr : Real) return Real_Result;
   function Subgrid_Black_Hole_Growth_Rate_Msun_Yr_With
     (S : Settings_Type; Accretion_Rate_Msun_Yr : Real) return Real_Result;

end Ricemath_Blackhole.Subgrid;
