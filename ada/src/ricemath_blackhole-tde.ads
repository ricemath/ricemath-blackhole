with Ricemath_Blackhole.Settings;

--  Tidal disruption of a star by a black hole. Same names, units, ranges and errors as the Rust module `tde`.
--  A mass is in solar masses, a radius of a star is in solar radii, a time is in years. A bad input gives a
--  Real_Result with the status, the argument and the reason. The plain form uses Default_Settings; the
--  `_With` form takes the settings of the caller.
package Ricemath_Blackhole.Tde is

   use Ricemath_Blackhole.Settings;

   function Tde_Tidal_Radius (Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun : Real) return Real_Result;
   function Tde_Tidal_Radius_With
     (S : Settings_Type; Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun : Real) return Real_Result;

   function Tde_Tidal_Radius_Rg (Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun : Real) return Real_Result;
   function Tde_Tidal_Radius_Rg_With
     (S : Settings_Type; Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun : Real) return Real_Result;

   function Tde_Penetration_Factor
     (Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun, Pericentre_Radius : Real) return Real_Result;
   function Tde_Penetration_Factor_With
     (S : Settings_Type; Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun, Pericentre_Radius : Real) return Real_Result;

   function Tde_Hills_Mass_Msun (Star_Mass_Msun, Star_Radius_Rsun : Real) return Real_Result;
   function Tde_Hills_Mass_Msun_With
     (S : Settings_Type; Star_Mass_Msun, Star_Radius_Rsun : Real) return Real_Result;

   function Tde_Debris_Energy_Spread (Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun : Real) return Real_Result;
   function Tde_Debris_Energy_Spread_With
     (S : Settings_Type; Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun : Real) return Real_Result;

   function Tde_Fallback_Time_Yr (Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun : Real) return Real_Result;
   function Tde_Fallback_Time_Yr_With
     (S : Settings_Type; Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun : Real) return Real_Result;

   function Tde_Peak_Fallback_Rate_Msun_Yr (Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun : Real) return Real_Result;
   function Tde_Peak_Fallback_Rate_Msun_Yr_With
     (S : Settings_Type; Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun : Real) return Real_Result;

   function Tde_Fallback_Rate_Msun_Yr
     (Time_Yr, Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun : Real) return Real_Result;
   function Tde_Fallback_Rate_Msun_Yr_With
     (S : Settings_Type; Time_Yr, Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun : Real) return Real_Result;

   function Tde_Peak_Fallback_Eddington_Ratio (Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun : Real) return Real_Result;
   function Tde_Peak_Fallback_Eddington_Ratio_With
     (S : Settings_Type; Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun : Real) return Real_Result;

   function Tde_Super_Eddington_End_Time_Yr (Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun : Real) return Real_Result;
   function Tde_Super_Eddington_End_Time_Yr_With
     (S : Settings_Type; Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun : Real) return Real_Result;

end Ricemath_Blackhole.Tde;
