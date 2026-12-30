with Ricemath_Blackhole.Settings;

--  Accretion flows: the Eddington limit, the thin disc, disc time scales, the Toomre parameter and the
--  Bondi and Bondi-Hoyle-Lyttleton rates. Same names, units, ranges and errors as the Rust module
--  `accretion`. A mass is in solar masses, a radius named `_rg` is in G M / c^2, a density is in kg/m^3
--  and a speed is in m/s. A bad input gives a Real_Result with the status, the argument and the reason.
--  The plain form uses Default_Settings; the `_With` form takes the settings of the caller.
package Ricemath_Blackhole.Accretion is

   use Ricemath_Blackhole.Settings;

   function Accretion_Eddington_Luminosity_Erg_S (Mass_Msun : Real) return Real_Result;
   function Accretion_Eddington_Luminosity_Erg_S_With (S : Settings_Type; Mass_Msun : Real) return Real_Result;

   function Accretion_Eddington_Accretion_Rate_Msun_Yr (Mass_Msun : Real) return Real_Result;
   function Accretion_Eddington_Accretion_Rate_Msun_Yr_With (S : Settings_Type; Mass_Msun : Real) return Real_Result;

   function Accretion_Thin_Disc_Flux
     (Mass_Msun, Accretion_Rate_Msun_Yr, Radius_Rg, Inner_Radius_Rg : Real) return Real_Result;
   function Accretion_Thin_Disc_Flux_With
     (S : Settings_Type; Mass_Msun, Accretion_Rate_Msun_Yr, Radius_Rg, Inner_Radius_Rg : Real) return Real_Result;

   function Accretion_Thin_Disc_Temperature
     (Mass_Msun, Accretion_Rate_Msun_Yr, Radius_Rg, Inner_Radius_Rg : Real) return Real_Result;
   function Accretion_Thin_Disc_Temperature_With
     (S : Settings_Type; Mass_Msun, Accretion_Rate_Msun_Yr, Radius_Rg, Inner_Radius_Rg : Real) return Real_Result;

   function Accretion_Disc_Viscous_Time_Yr
     (Mass_Msun, Radius_Rg, Viscosity_Alpha, Aspect_Ratio : Real) return Real_Result;
   function Accretion_Disc_Viscous_Time_Yr_With
     (S : Settings_Type; Mass_Msun, Radius_Rg, Viscosity_Alpha, Aspect_Ratio : Real) return Real_Result;

   function Accretion_Toomre_Q_Gas (Sound_Speed, Epicyclic_Frequency, Surface_Density : Real) return Real_Result;
   function Accretion_Toomre_Q_Gas_With
     (S : Settings_Type; Sound_Speed, Epicyclic_Frequency, Surface_Density : Real) return Real_Result;

   function Accretion_Bondi_Radius (Mass_Msun, Sound_Speed : Real) return Real_Result;
   function Accretion_Bondi_Radius_With (S : Settings_Type; Mass_Msun, Sound_Speed : Real) return Real_Result;

   function Accretion_Bondi_Eigenvalue (Adiabatic_Index : Real) return Real_Result;
   --  Uses no setting. Range: 1 to 5/3, both ends included.

   function Accretion_Bondi_Accretion_Rate_Msun_Yr
     (Mass_Msun, Density, Sound_Speed, Adiabatic_Index : Real) return Real_Result;
   function Accretion_Bondi_Accretion_Rate_Msun_Yr_With
     (S : Settings_Type; Mass_Msun, Density, Sound_Speed, Adiabatic_Index : Real) return Real_Result;

   function Accretion_Bondi_Hoyle_Lyttleton_Rate_Msun_Yr
     (Mass_Msun, Density, Sound_Speed, Relative_Speed : Real) return Real_Result;
   function Accretion_Bondi_Hoyle_Lyttleton_Rate_Msun_Yr_With
     (S : Settings_Type; Mass_Msun, Density, Sound_Speed, Relative_Speed : Real) return Real_Result;

end Ricemath_Blackhole.Accretion;
