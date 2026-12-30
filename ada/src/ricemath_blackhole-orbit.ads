with Ricemath_Blackhole.Settings;

--  Orbit of a star around a black hole: period, Kepler equation, sky offsets, radial velocity and
--  relativistic effects. Same names, units, ranges and errors as the Rust module `orbit`. An angle is in
--  radians, a mass in solar masses, a length in au or arcsec as the name says. A bad input gives a
--  Real_Result with the status, the argument and the reason. The plain form uses Default_Settings; the
--  `_With` form takes the settings of the caller.
package Ricemath_Blackhole.Orbit is

   use Ricemath_Blackhole.Settings;

   function Orbit_Orbital_Period_Yr (Mass_Msun, Semi_Major_Axis_Au : Real) return Real_Result;
   function Orbit_Orbital_Period_Yr_With
     (S : Settings_Type; Mass_Msun, Semi_Major_Axis_Au : Real) return Real_Result;

   function Orbit_Eccentric_Anomaly_Rad (Mean_Anomaly_Rad, Eccentricity : Real) return Real_Result;

   function Orbit_True_Anomaly_Rad (Eccentric_Anomaly_Rad, Eccentricity : Real) return Real_Result;

   function Orbit_Sky_Offset_North_Arcsec
     (Semi_Major_Axis_Arcsec, Eccentricity, Inclination_Rad, Node_Rad, Pericentre_Rad, Eccentric_Anomaly_Rad : Real)
      return Real_Result;

   function Orbit_Sky_Offset_East_Arcsec
     (Semi_Major_Axis_Arcsec, Eccentricity, Inclination_Rad, Node_Rad, Pericentre_Rad, Eccentric_Anomaly_Rad : Real)
      return Real_Result;

   function Orbit_Radial_Velocity_Km_S
     (Mass_Msun, Semi_Major_Axis_Au, Eccentricity, Inclination_Rad, Pericentre_Rad, Eccentric_Anomaly_Rad : Real)
      return Real_Result;
   function Orbit_Radial_Velocity_Km_S_With
     (S : Settings_Type;
      Mass_Msun, Semi_Major_Axis_Au, Eccentricity, Inclination_Rad, Pericentre_Rad, Eccentric_Anomaly_Rad : Real)
      return Real_Result;

   function Orbit_Schwarzschild_Precession_Rad (Mass_Msun, Semi_Major_Axis_Au, Eccentricity : Real) return Real_Result;
   function Orbit_Schwarzschild_Precession_Rad_With
     (S : Settings_Type; Mass_Msun, Semi_Major_Axis_Au, Eccentricity : Real) return Real_Result;

   function Orbit_Relativistic_Redshift
     (Mass_Msun, Semi_Major_Axis_Au, Eccentricity, Eccentric_Anomaly_Rad : Real) return Real_Result;
   function Orbit_Relativistic_Redshift_With
     (S : Settings_Type; Mass_Msun, Semi_Major_Axis_Au, Eccentricity, Eccentric_Anomaly_Rad : Real)
      return Real_Result;

   function Orbit_Roemer_Delay_S
     (Semi_Major_Axis_Au, Eccentricity, Inclination_Rad, Pericentre_Rad, Eccentric_Anomaly_Rad : Real)
      return Real_Result;
   function Orbit_Roemer_Delay_S_With
     (S : Settings_Type;
      Semi_Major_Axis_Au, Eccentricity, Inclination_Rad, Pericentre_Rad, Eccentric_Anomaly_Rad : Real)
      return Real_Result;

   function Orbit_Shapiro_Delay_S
     (Mass_Msun, Eccentricity, Inclination_Rad, Pericentre_Rad, Eccentric_Anomaly_Rad : Real) return Real_Result;
   function Orbit_Shapiro_Delay_S_With
     (S : Settings_Type; Mass_Msun, Eccentricity, Inclination_Rad, Pericentre_Rad, Eccentric_Anomaly_Rad : Real)
      return Real_Result;

end Ricemath_Blackhole.Orbit;
