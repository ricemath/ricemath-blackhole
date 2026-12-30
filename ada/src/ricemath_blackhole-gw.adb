with Ada.Numerics;
with Ada.Numerics.Long_Elementary_Functions;

package body Ricemath_Blackhole.Gw is

   use Ada.Numerics.Long_Elementary_Functions;

   Pi : constant Real := Ada.Numerics.Pi;

   function Fail (Argument : String) return Real_Result is
     ((Value => 0.0, Outcome => Failure (Out_Of_Range, Argument, "outside the range")));

   function Finite (V : Real) return Boolean is (V = V and then abs V <= Real'Last);

   function Done (V : Real) return Real_Result is
     (if Finite (V) then (Value => V, Outcome => Success)
      else (Value => 0.0, Outcome => Failure (Not_Finite, "result", "the result is not finite")));

   function Get (S : Settings_Type; Key : String) return Real is
      M : Measured;
      O : Result;
   begin
      Settings_Get (S, Key, M, O);
      return M.Value;
   end Get;

   function Positive (V : Real) return Boolean is (Finite (V) and then V > 0.0);

   function Gw_Gw_Frequency_Hz_With (S : Settings_Type; Orbital_Period_Yr, Redshift : Real) return Real_Result is
   begin
      if not Positive (Orbital_Period_Yr) then
         return Fail ("orbital_period_yr");
      elsif not (Finite (Redshift) and then Redshift >= 0.0) then
         return Fail ("redshift");
      end if;
      return Done (2.0 / (Orbital_Period_Yr * Get (S, "constants.julian_year") * (1.0 + Redshift)));
   end Gw_Gw_Frequency_Hz_With;

   function Gw_Gw_Frequency_Hz (Orbital_Period_Yr, Redshift : Real) return Real_Result is
     (Gw_Gw_Frequency_Hz_With (Default_Settings, Orbital_Period_Yr, Redshift));

   function Gw_Strain_Amplitude_Face_On_With
     (S : Settings_Type; Chirp_Mass_Msun, Gw_Frequency_Hz, Distance_Mpc : Real) return Real_Result
   is
      Gm, Pf, C, C2 : Real;
   begin
      if not Positive (Chirp_Mass_Msun) then
         return Fail ("chirp_mass_msun");
      elsif not Positive (Gw_Frequency_Hz) then
         return Fail ("gw_frequency_hz");
      elsif not Positive (Distance_Mpc) then
         return Fail ("distance_mpc");
      end if;
      Gm := (Get (S, "constants.solar_mass_parameter") * Chirp_Mass_Msun) ** (5.0 / 3.0);
      Pf := (Pi * Gw_Frequency_Hz) ** (2.0 / 3.0);
      C := Get (S, "constants.speed_of_light");
      C2 := C * C;
      return Done (4.0 * Gm * Pf / (C2 * C2 * Distance_Mpc * 1.0e6 * Get (S, "constants.parsec")));
   end Gw_Strain_Amplitude_Face_On_With;

   function Gw_Strain_Amplitude_Face_On (Chirp_Mass_Msun, Gw_Frequency_Hz, Distance_Mpc : Real) return Real_Result is
     (Gw_Strain_Amplitude_Face_On_With (Default_Settings, Chirp_Mass_Msun, Gw_Frequency_Hz, Distance_Mpc));

   function Gw_Background_Characteristic_Strain
     (Frequency_Hz, Amplitude, Reference_Frequency_Hz, Spectral_Exponent : Real) return Real_Result is
   begin
      if not Positive (Frequency_Hz) then
         return Fail ("frequency_hz");
      elsif not Positive (Amplitude) then
         return Fail ("amplitude");
      elsif not Positive (Reference_Frequency_Hz) then
         return Fail ("reference_frequency_hz");
      elsif not Finite (Spectral_Exponent) then
         return Fail ("spectral_exponent");
      end if;
      return Done (Amplitude * (Frequency_Hz / Reference_Frequency_Hz) ** Spectral_Exponent);
   end Gw_Background_Characteristic_Strain;

   function Gw_Hellings_Downs (Separation_Rad : Real) return Real_Result is
      Sh, Xx : Real;
   begin
      if not (Finite (Separation_Rad) and then Separation_Rad >= 0.0 and then Separation_Rad <= Pi) then
         return Fail ("separation_rad");
      end if;
      Sh := Sin (Separation_Rad / 2.0);
      Xx := Sh * Sh;
      if Xx = 0.0 then
         return Done (0.5);
      end if;
      return Done (0.5 - Xx / 4.0 + 1.5 * Xx * Log (Xx));
   end Gw_Hellings_Downs;

end Ricemath_Blackhole.Gw;
