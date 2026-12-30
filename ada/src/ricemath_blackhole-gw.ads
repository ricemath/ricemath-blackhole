with Ricemath_Blackhole.Settings;

--  Gravitational waves of a binary: the observed frequency, the strain of a circular binary seen face on,
--  the characteristic strain of a background and the Hellings-Downs curve. Same names, units, ranges and
--  errors as the Rust module `gw`. The names follow the C header (module name, then function name).
--  A bad input gives a Real_Result with the status, the argument and the reason.
package Ricemath_Blackhole.Gw is

   use Ricemath_Blackhole.Settings;

   function Gw_Gw_Frequency_Hz (Orbital_Period_Yr, Redshift : Real) return Real_Result;
   function Gw_Gw_Frequency_Hz_With (S : Settings_Type; Orbital_Period_Yr, Redshift : Real) return Real_Result;

   function Gw_Strain_Amplitude_Face_On (Chirp_Mass_Msun, Gw_Frequency_Hz, Distance_Mpc : Real) return Real_Result;
   function Gw_Strain_Amplitude_Face_On_With
     (S : Settings_Type; Chirp_Mass_Msun, Gw_Frequency_Hz, Distance_Mpc : Real) return Real_Result;

   --  Uses no setting.
   function Gw_Background_Characteristic_Strain
     (Frequency_Hz, Amplitude, Reference_Frequency_Hz, Spectral_Exponent : Real) return Real_Result;

   --  Uses no setting. Range: 0 to pi, both ends included.
   function Gw_Hellings_Downs (Separation_Rad : Real) return Real_Result;

end Ricemath_Blackhole.Gw;
