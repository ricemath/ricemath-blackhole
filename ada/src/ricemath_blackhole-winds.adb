with Ada.Numerics;
with Ada.Numerics.Long_Elementary_Functions;

package body Ricemath_Blackhole.Winds is

   use Ada.Numerics.Long_Elementary_Functions;

   Pi       : constant Real := Ada.Numerics.Pi;
   M_Per_Km : constant Real := 1.0e3;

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

   function Cbrt (X : Real) return Real is (X ** (1.0 / 3.0));

   function Mu_E_Bad (S : Settings_Type) return Boolean is
      V : constant Real := Get (S, "electron_mean_molecular_weight");
   begin
      return not (Finite (V) and then V >= 1.0 and then V <= 2.5);
   end Mu_E_Bad;

   function Eta_Bad (S : Settings_Type) return Boolean is
      V : constant Real := Get (S, "radiative_efficiency");
   begin
      return not (Finite (V) and then V > 0.0 and then V < 1.0);
   end Eta_Bad;

   function Winds_Momentum_Driven_Critical_Mass_Msun_With
     (S : Settings_Type; Velocity_Dispersion_Km_S, Gas_Fraction : Real) return Real_Result
   is
      Mu    : Real;
      Kappa : Real;
      V     : Real;
   begin
      if not Positive (Velocity_Dispersion_Km_S) then
         return Fail ("velocity_dispersion_km_s");
      elsif not (Positive (Gas_Fraction) and then Gas_Fraction <= 1.0) then
         return Fail ("gas_fraction");
      elsif Mu_E_Bad (S) then
         return Fail ("electron_mean_molecular_weight");
      end if;
      Mu := Get (S, "electron_mean_molecular_weight");
      Kappa := Get (S, "constants.thomson_cross_section") / (Get (S, "constants.proton_mass") * Mu);
      V := Velocity_Dispersion_Km_S * M_Per_Km;
      return Done (Gas_Fraction * Kappa * (V * V) * (V * V)
                   / (Pi * Get (S, "constants.gravitational_constant") * Get (S, "constants.solar_mass_parameter")));
   end Winds_Momentum_Driven_Critical_Mass_Msun_With;

   function Winds_Momentum_Driven_Critical_Mass_Msun (Velocity_Dispersion_Km_S, Gas_Fraction : Real) return Real_Result is
     (Winds_Momentum_Driven_Critical_Mass_Msun_With (Default_Settings, Velocity_Dispersion_Km_S, Gas_Fraction));

   function Winds_Energy_Driven_Shell_Speed_Km_S_With
     (S : Settings_Type; Velocity_Dispersion_Km_S, Eddington_Ratio, Gas_Fraction_Ratio : Real) return Real_Result
   is
      C : Real;
   begin
      if not Positive (Velocity_Dispersion_Km_S) then
         return Fail ("velocity_dispersion_km_s");
      elsif not Positive (Eddington_Ratio) then
         return Fail ("eddington_ratio");
      elsif not Positive (Gas_Fraction_Ratio) then
         return Fail ("gas_fraction_ratio");
      elsif Eta_Bad (S) then
         return Fail ("radiative_efficiency");
      end if;
      C := Get (S, "constants.speed_of_light") / M_Per_Km;
      return Done (Cbrt (2.0 * Get (S, "radiative_efficiency") * Eddington_Ratio * Gas_Fraction_Ratio
                         * Velocity_Dispersion_Km_S * Velocity_Dispersion_Km_S * C / 3.0));
   end Winds_Energy_Driven_Shell_Speed_Km_S_With;

   function Winds_Energy_Driven_Shell_Speed_Km_S
     (Velocity_Dispersion_Km_S, Eddington_Ratio, Gas_Fraction_Ratio : Real) return Real_Result is
     (Winds_Energy_Driven_Shell_Speed_Km_S_With
        (Default_Settings, Velocity_Dispersion_Km_S, Eddington_Ratio, Gas_Fraction_Ratio));

   function Winds_Energy_Driven_Outflow_Speed_Km_S_With
     (S : Settings_Type; Velocity_Dispersion_Km_S, Eddington_Ratio, Gas_Fraction_Ratio, Adiabatic_Index : Real)
      return Real_Result
   is
      R : Real_Result;
   begin
      if not (Finite (Adiabatic_Index) and then Adiabatic_Index >= 1.0 and then Adiabatic_Index <= 5.0 / 3.0) then
         return Fail ("adiabatic_index");
      end if;
      R := Winds_Energy_Driven_Shell_Speed_Km_S_With
        (S, Velocity_Dispersion_Km_S, Eddington_Ratio, Gas_Fraction_Ratio);
      if not Is_Ok (R.Outcome) then
         return R;
      end if;
      return Done (R.Value * ((Adiabatic_Index + 1.0) / 2.0));
   end Winds_Energy_Driven_Outflow_Speed_Km_S_With;

   function Winds_Energy_Driven_Outflow_Speed_Km_S
     (Velocity_Dispersion_Km_S, Eddington_Ratio, Gas_Fraction_Ratio, Adiabatic_Index : Real) return Real_Result is
     (Winds_Energy_Driven_Outflow_Speed_Km_S_With
        (Default_Settings, Velocity_Dispersion_Km_S, Eddington_Ratio, Gas_Fraction_Ratio, Adiabatic_Index));

end Ricemath_Blackhole.Winds;
