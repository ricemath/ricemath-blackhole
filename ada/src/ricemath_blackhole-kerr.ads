with Ricemath_Blackhole.Settings;

--  Kerr black holes: radii, circular equatorial orbits and orbital frequencies. Same names, units, ranges
--  and errors as the Rust module `kerr`. `Spin` is from -1 to 1; a name with `_Rg` is a radius in G M / c^2.
--  A bad input gives a Real_Result with the status, the argument and the reason. Only the functions with a
--  length or a frequency in SI units use constants, so only they have a `_With` form.
package Ricemath_Blackhole.Kerr is

   use Ricemath_Blackhole.Settings;

   function Kerr_Gravitational_Radius (Mass_Msun : Real) return Real_Result;
   function Kerr_Gravitational_Radius_With (S : Settings_Type; Mass_Msun : Real) return Real_Result;

   function Kerr_Horizon_Radius_Rg (Spin : Real) return Real_Result;
   function Kerr_Isco_Radius_Rg (Spin : Real) return Real_Result;
   function Kerr_Photon_Orbit_Radius_Rg (Spin : Real) return Real_Result;
   function Kerr_Orbit_Specific_Energy (Spin, Radius_Rg : Real) return Real_Result;
   function Kerr_Isco_Efficiency (Spin : Real) return Real_Result;
   function Kerr_Spin_From_Isco_Efficiency (Efficiency : Real) return Real_Result;

   function Kerr_Orbital_Frequency_Hz (Mass_Msun, Spin, Radius_Rg : Real) return Real_Result;
   function Kerr_Orbital_Frequency_Hz_With
     (S : Settings_Type; Mass_Msun, Spin, Radius_Rg : Real) return Real_Result;

   function Kerr_Radial_Epicyclic_Frequency_Hz (Mass_Msun, Spin, Radius_Rg : Real) return Real_Result;
   function Kerr_Radial_Epicyclic_Frequency_Hz_With
     (S : Settings_Type; Mass_Msun, Spin, Radius_Rg : Real) return Real_Result;

   function Kerr_Vertical_Epicyclic_Frequency_Hz (Mass_Msun, Spin, Radius_Rg : Real) return Real_Result;
   function Kerr_Vertical_Epicyclic_Frequency_Hz_With
     (S : Settings_Type; Mass_Msun, Spin, Radius_Rg : Real) return Real_Result;

end Ricemath_Blackhole.Kerr;
