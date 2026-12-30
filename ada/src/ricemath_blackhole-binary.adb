with Ada.Numerics.Long_Elementary_Functions;

package body Ricemath_Blackhole.Binary is

   use Ada.Numerics.Long_Elementary_Functions;

   function Fail (Argument : String) return Real_Result is
     ((Value => 0.0, Outcome => Failure (Out_Of_Range, Argument, "outside the range")));

   function Finite (V : Real) return Boolean is (V = V and then abs V <= Real'Last);

   function Done (V : Real) return Real_Result is
     (if Finite (V) then (Value => V, Outcome => Success)
      else (Value => 0.0, Outcome => Failure (Not_Finite, "result", "the result is not finite")));

   function Positive (V : Real) return Boolean is (Finite (V) and then V > 0.0);

   function Ecc_Ok (E : Real) return Boolean is (Finite (E) and then E >= 0.0 and then E < 1.0);

   function Get (S : Settings_Type; Key : String) return Real is
      M : Measured;
      O : Result;
   begin
      Settings_Get (S, Key, M, O);
      return M.Value;
   end Get;

   function Binary_Chirp_Mass_Msun (Mass1_Msun, Mass2_Msun : Real) return Real_Result is
   begin
      if not Positive (Mass1_Msun) then
         return Fail ("mass1_msun");
      elsif not Positive (Mass2_Msun) then
         return Fail ("mass2_msun");
      end if;
      return Done (((Mass1_Msun * Mass2_Msun) ** (3.0 / 5.0)) / ((Mass1_Msun + Mass2_Msun) ** (1.0 / 5.0)));
   end Binary_Chirp_Mass_Msun;

   function Binary_Eccentricity_Enhancement (Eccentricity : Real) return Real_Result is
      E2  : constant Real := Eccentricity * Eccentricity;
      Num : Real;
   begin
      if not Ecc_Ok (Eccentricity) then
         return Fail ("eccentricity");
      end if;
      Num := 1.0 + (73.0 / 24.0) * E2 + (37.0 / 96.0) * E2 * E2;
      return Done (Num / ((1.0 - E2) ** (7.0 / 2.0)));
   end Binary_Eccentricity_Enhancement;

   function Binary_Merger_Time_Yr_With
     (S : Settings_Type; Mass1_Msun, Mass2_Msun, Semi_Major_Axis_Pc, Eccentricity : Real) return Real_Result
   is
      Fit_Prefix : constant String := "eccentric_merger_time.";
      Gms, C, Pc, Yr, Big, A_M, C2, A2, Tc, G, F : Real;
   begin
      if not Positive (Mass1_Msun) then
         return Fail ("mass1_msun");
      elsif not Positive (Mass2_Msun) then
         return Fail ("mass2_msun");
      elsif not Positive (Semi_Major_Axis_Pc) then
         return Fail ("semi_major_axis_pc");
      elsif not Ecc_Ok (Eccentricity) then
         return Fail ("eccentricity");
      end if;
      for K in 1 .. 3 loop
         declare
            Idx : constant String := (if K = 1 then "1" elsif K = 2 then "2" else "3");
            Cf  : constant Real := Get (S, Fit_Prefix & "coefficient_" & Idx);
            N   : constant Real := Get (S, Fit_Prefix & "exponent_" & Idx);
         begin
            if not (Finite (Cf) and then Cf >= 0.0 and then Finite (N) and then N > 0.0) then
               return Fail ("eccentric_merger_time");
            end if;
         end;
      end loop;
      Gms := Get (S, "constants.solar_mass_parameter");
      C := Get (S, "constants.speed_of_light");
      Pc := Get (S, "constants.parsec");
      Yr := Get (S, "constants.julian_year");
      Big := Mass1_Msun + Mass2_Msun;
      A_M := Semi_Major_Axis_Pc * Pc;
      C2 := C * C;
      A2 := A_M * A_M;
      Tc := (5.0 / 256.0) * (C2 * C2 * C) * (A2 * A2) / (Gms * Gms * Gms * Mass1_Msun * Mass2_Msun * Big) / Yr;
      G := 1.0 - Eccentricity * Eccentricity;
      F := 1.0;
      if Eccentricity > 0.0 then
         for K in 1 .. 3 loop
            declare
               Idx : constant String := (if K = 1 then "1" elsif K = 2 then "2" else "3");
            begin
               F := F + Get (S, Fit_Prefix & "coefficient_" & Idx)
                 * (Eccentricity ** Get (S, Fit_Prefix & "exponent_" & Idx));
            end;
         end loop;
      end if;
      return Done (Tc * F * (G ** (7.0 / 2.0)));
   end Binary_Merger_Time_Yr_With;

   function Binary_Merger_Time_Yr (Mass1_Msun, Mass2_Msun, Semi_Major_Axis_Pc, Eccentricity : Real)
      return Real_Result is
     (Binary_Merger_Time_Yr_With (Default_Settings, Mass1_Msun, Mass2_Msun, Semi_Major_Axis_Pc, Eccentricity));

   function Binary_Stellar_Hardening_Time_Yr_With
     (S : Settings_Type; Semi_Major_Axis_Pc, Stellar_Density_Msun_Pc3, Velocity_Dispersion_Km_S, Hardening_Rate : Real)
      return Real_Result
   is
      Gms, Pc, Yr : Real;
   begin
      if not Positive (Semi_Major_Axis_Pc) then
         return Fail ("semi_major_axis_pc");
      elsif not Positive (Stellar_Density_Msun_Pc3) then
         return Fail ("stellar_density_msun_pc3");
      elsif not Positive (Velocity_Dispersion_Km_S) then
         return Fail ("velocity_dispersion_km_s");
      elsif not Positive (Hardening_Rate) then
         return Fail ("hardening_rate");
      end if;
      Gms := Get (S, "constants.solar_mass_parameter");
      Pc := Get (S, "constants.parsec");
      Yr := Get (S, "constants.julian_year");
      return Done
        (Velocity_Dispersion_Km_S * 1000.0 * Pc * Pc
         / (Gms * Stellar_Density_Msun_Pc3 * Hardening_Rate * Semi_Major_Axis_Pc) / Yr);
   end Binary_Stellar_Hardening_Time_Yr_With;

   function Binary_Stellar_Hardening_Time_Yr
     (Semi_Major_Axis_Pc, Stellar_Density_Msun_Pc3, Velocity_Dispersion_Km_S, Hardening_Rate : Real)
      return Real_Result is
     (Binary_Stellar_Hardening_Time_Yr_With
        (Default_Settings, Semi_Major_Axis_Pc, Stellar_Density_Msun_Pc3, Velocity_Dispersion_Km_S, Hardening_Rate));

end Ricemath_Blackhole.Binary;
