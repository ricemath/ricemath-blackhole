with Ada.Numerics.Long_Elementary_Functions;
with Ricemath_Blackhole.Accretion;

package body Ricemath_Blackhole.Subgrid is

   use Ada.Numerics.Long_Elementary_Functions;

   Erg_Per_W : constant Real := 1.0e7;

   function Fail (Argument : String) return Real_Result is
     ((Value => 0.0, Outcome => Failure (Out_Of_Range, Argument, "outside the range")));

   function Finite (V : Real) return Boolean is (V = V and then abs V <= Real'Last);

   function Done (V : Real) return Real_Result is
     (if Finite (V) then (Value => V, Outcome => Success)
      else (Value => 0.0, Outcome => Failure (Not_Finite, "result", "the result is not finite")));

   function Positive (V : Real) return Boolean is (Finite (V) and then V > 0.0);

   function Get (S : Settings_Type; Key : String) return Real is
      M : Measured;
      O : Result;
   begin
      Settings_Get (S, Key, M, O);
      return M.Value;
   end Get;

   function Subgrid_Capped_Bondi_Rate_Msun_Yr_With
     (S : Settings_Type; Mass_Msun, Density, Sound_Speed, Relative_Speed, Boost_Factor : Real) return Real_Result
   is
      H, E : Real_Result;
   begin
      if not Positive (Boost_Factor) then
         return Fail ("boost_factor");
      end if;
      H := Accretion.Accretion_Bondi_Hoyle_Lyttleton_Rate_Msun_Yr_With
        (S, Mass_Msun, Density, Sound_Speed, Relative_Speed);
      if not Is_Ok (H.Outcome) then
         return H;
      end if;
      E := Accretion.Accretion_Eddington_Accretion_Rate_Msun_Yr_With (S, Mass_Msun);
      if not Is_Ok (E.Outcome) then
         return E;
      end if;
      return Done (Real'Min (Boost_Factor * H.Value, E.Value));
   end Subgrid_Capped_Bondi_Rate_Msun_Yr_With;

   function Subgrid_Capped_Bondi_Rate_Msun_Yr
     (Mass_Msun, Density, Sound_Speed, Relative_Speed, Boost_Factor : Real) return Real_Result is
     (Subgrid_Capped_Bondi_Rate_Msun_Yr_With
        (Default_Settings, Mass_Msun, Density, Sound_Speed, Relative_Speed, Boost_Factor));

   function Subgrid_Rotation_Limited_Accretion_Factor
     (Sound_Speed, Rotation_Speed, Viscosity_Parameter : Real) return Real_Result
   is
      R : Real;
   begin
      if not Positive (Sound_Speed) then
         return Fail ("sound_speed");
      elsif not Positive (Rotation_Speed) then
         return Fail ("rotation_speed");
      elsif not Positive (Viscosity_Parameter) then
         return Fail ("viscosity_parameter");
      end if;
      R := Sound_Speed / Rotation_Speed;
      return Done (Real'Min (R * R * R / Viscosity_Parameter, 1.0));
   end Subgrid_Rotation_Limited_Accretion_Factor;

   function Subgrid_Density_Boost_Factor_With (S : Settings_Type; Hydrogen_Density_Cm3 : Real) return Real_Result is
      Ns : constant Real := Get (S, "density_boost.threshold_density_cm3");
      P  : constant Real := Get (S, "density_boost.slope");
   begin
      if not Positive (Hydrogen_Density_Cm3) then
         return Fail ("hydrogen_density_cm3");
      elsif not (Positive (Ns) and then Finite (P) and then P >= 0.0) then
         return Fail ("density_boost");
      end if;
      return Done (Real'Max ((Hydrogen_Density_Cm3 / Ns) ** P, 1.0));
   end Subgrid_Density_Boost_Factor_With;

   function Subgrid_Density_Boost_Factor (Hydrogen_Density_Cm3 : Real) return Real_Result is
     (Subgrid_Density_Boost_Factor_With (Default_Settings, Hydrogen_Density_Cm3));

   function Feedback_Bad (S : Settings_Type) return Boolean is
      Er : constant Real := Get (S, "thermal_feedback.radiative_efficiency");
      Ef : constant Real := Get (S, "thermal_feedback.coupling_efficiency");
   begin
      return not (Finite (Er) and then Er > 0.0 and then Er < 1.0 and then Finite (Ef) and then Ef > 0.0
                  and then Ef <= 1.0);
   end Feedback_Bad;

   function Subgrid_Thermal_Feedback_Power_Erg_S_With
     (S : Settings_Type; Accretion_Rate_Msun_Yr : Real) return Real_Result
   is
      C    : constant Real := Get (S, "constants.speed_of_light");
      Unit : constant Real :=
        Get (S, "constants.solar_mass_parameter") / Get (S, "constants.gravitational_constant")
        / Get (S, "constants.julian_year");
   begin
      if not (Finite (Accretion_Rate_Msun_Yr) and then Accretion_Rate_Msun_Yr >= 0.0) then
         return Fail ("accretion_rate_msun_yr");
      elsif Feedback_Bad (S) then
         return Fail ("thermal_feedback");
      end if;
      return Done (Get (S, "thermal_feedback.coupling_efficiency") * Get (S, "thermal_feedback.radiative_efficiency")
                   * C * C * Unit * Erg_Per_W * Accretion_Rate_Msun_Yr);
   end Subgrid_Thermal_Feedback_Power_Erg_S_With;

   function Subgrid_Thermal_Feedback_Power_Erg_S (Accretion_Rate_Msun_Yr : Real) return Real_Result is
     (Subgrid_Thermal_Feedback_Power_Erg_S_With (Default_Settings, Accretion_Rate_Msun_Yr));

   function Subgrid_Black_Hole_Growth_Rate_Msun_Yr_With
     (S : Settings_Type; Accretion_Rate_Msun_Yr : Real) return Real_Result is
   begin
      if not (Finite (Accretion_Rate_Msun_Yr) and then Accretion_Rate_Msun_Yr >= 0.0) then
         return Fail ("accretion_rate_msun_yr");
      elsif Feedback_Bad (S) then
         return Fail ("thermal_feedback");
      end if;
      return Done ((1.0 - Get (S, "thermal_feedback.radiative_efficiency")) * Accretion_Rate_Msun_Yr);
   end Subgrid_Black_Hole_Growth_Rate_Msun_Yr_With;

   function Subgrid_Black_Hole_Growth_Rate_Msun_Yr (Accretion_Rate_Msun_Yr : Real) return Real_Result is
     (Subgrid_Black_Hole_Growth_Rate_Msun_Yr_With (Default_Settings, Accretion_Rate_Msun_Yr));

end Ricemath_Blackhole.Subgrid;
