with Ada.Numerics;
with Ada.Numerics.Long_Elementary_Functions;

package body Ricemath_Blackhole.Tde is

   use Ada.Numerics.Long_Elementary_Functions;

   Pi : constant Real := Ada.Numerics.Pi;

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

   --  The settings of the module, each with its range (the argument of an error is the name of the setting).
   function Setting (S : Settings_Type; Key : String; Ok : Boolean) return Real_Result is
     (if Ok then (Value => Get (S, Key), Outcome => Success) else Fail (Key));

   function Eta_Of (S : Settings_Type) return Real_Result is
      V : constant Real := Get (S, "tidal_radius_structure_factor");
   begin
      return Setting (S, "tidal_radius_structure_factor", Positive (V));
   end Eta_Of;

   function X_Of (S : Settings_Type) return Real_Result is
      V : constant Real := Get (S, "hills_critical_radius_rg");
   begin
      return Setting (S, "hills_critical_radius_rg", Finite (V) and then V >= 1.0 and then V <= 6.0);
   end X_Of;

   function K_Of (S : Settings_Type) return Real_Result is
      V : constant Real := Get (S, "debris_energy_spread_factor");
   begin
      return Setting (S, "debris_energy_spread_factor", Positive (V));
   end K_Of;

   function W_Of (S : Settings_Type) return Real_Result is
      V : constant Real := Get (S, "bound_debris_fraction");
   begin
      return Setting (S, "bound_debris_fraction", Positive (V) and then V <= 1.0);
   end W_Of;

   function N_Of (S : Settings_Type) return Real_Result is
      V : constant Real := Get (S, "fallback_decay_index");
   begin
      return Setting (S, "fallback_decay_index", Finite (V) and then V > 1.0);
   end N_Of;

   function Mu_Of (S : Settings_Type) return Real_Result is
      V : constant Real := Get (S, "electron_mean_molecular_weight");
   begin
      return Setting (S, "electron_mean_molecular_weight", Finite (V) and then V >= 1.0 and then V <= 2.5);
   end Mu_Of;

   function Q_Of (S : Settings_Type) return Real_Result is
      V : constant Real := Get (S, "eddington_rate_efficiency");
   begin
      return Setting (S, "eddington_rate_efficiency", Positive (V));
   end Q_Of;

   --  Checks of the star arguments; Success when all are positive and finite.
   function Star (M, SM, SR : Real) return Result is
     (if not Positive (M) then Failure (Out_Of_Range, "mass_msun", "outside the range")
      elsif not Positive (SM) then Failure (Out_Of_Range, "star_mass_msun", "outside the range")
      elsif not Positive (SR) then Failure (Out_Of_Range, "star_radius_rsun", "outside the range")
      else Success);

   function Bad (R : Result) return Real_Result is ((Value => 0.0, Outcome => R));

   --  Formula pieces. Each gives the value or the first error.
   function Tidal (S : Settings_Type; M, SM, SR : Real) return Real_Result is
      Eta : constant Real_Result := Eta_Of (S);
   begin
      if not Is_Ok (Eta.Outcome) then
         return Eta;
      end if;
      return (Value => SR * Get (S, "constants.solar_radius") * (Eta.Value * Eta.Value * M / SM) ** (1.0 / 3.0),
              Outcome => Success);
   end Tidal;

   function Spread (S : Settings_Type; M, SM, SR : Real) return Real_Result is
      K  : constant Real_Result := K_Of (S);
      Rt : Real_Result;
   begin
      if not Is_Ok (K.Outcome) then
         return K;
      end if;
      Rt := Tidal (S, M, SM, SR);
      if not Is_Ok (Rt.Outcome) then
         return Rt;
      end if;
      return (Value => K.Value * Get (S, "constants.solar_mass_parameter") * M * SR
                       * Get (S, "constants.solar_radius") / (Rt.Value * Rt.Value),
              Outcome => Success);
   end Spread;

   function Tfb (S : Settings_Type; M, SM, SR : Real) return Real_Result is
      Sp : constant Real_Result := Spread (S, M, SM, SR);
      D2 : Real;
   begin
      if not Is_Ok (Sp.Outcome) then
         return Sp;
      end if;
      D2 := 2.0 * Sp.Value;
      return (Value => 2.0 * Pi * Get (S, "constants.solar_mass_parameter") * M / (D2 * Sqrt (D2))
                       / Get (S, "constants.julian_year"),
              Outcome => Success);
   end Tfb;

   function Peak (S : Settings_Type; M, SM, SR : Real) return Real_Result is
      N : constant Real_Result := N_Of (S);
      W : Real_Result;
      T : Real_Result;
   begin
      if not Is_Ok (N.Outcome) then
         return N;
      end if;
      W := W_Of (S);
      if not Is_Ok (W.Outcome) then
         return W;
      end if;
      T := Tfb (S, M, SM, SR);
      if not Is_Ok (T.Outcome) then
         return T;
      end if;
      return (Value => (N.Value - 1.0) * W.Value * SM / T.Value, Outcome => Success);
   end Peak;

   function Ratio (S : Settings_Type; M, SM, SR : Real) return Real_Result is
      Mu : constant Real_Result := Mu_Of (S);
      Q  : Real_Result;
      P  : Real_Result;
      C  : constant Real := Get (S, "constants.speed_of_light");
      L_Edd, Kg_S, Edd : Real;
   begin
      if not Is_Ok (Mu.Outcome) then
         return Mu;
      end if;
      Q := Q_Of (S);
      if not Is_Ok (Q.Outcome) then
         return Q;
      end if;
      P := Peak (S, M, SM, SR);
      if not Is_Ok (P.Outcome) then
         return P;
      end if;
      L_Edd := 4.0 * Pi * Get (S, "constants.solar_mass_parameter") * M * Get (S, "constants.proton_mass") * C
               * Mu.Value / Get (S, "constants.thomson_cross_section");
      Kg_S := L_Edd / (Q.Value * C * C);
      Edd := Kg_S * Get (S, "constants.julian_year")
             / (Get (S, "constants.solar_mass_parameter") / Get (S, "constants.gravitational_constant"));
      return (Value => P.Value / Edd, Outcome => Success);
   end Ratio;

   --  Wraps a piece after the star check.
   function Tde_Tidal_Radius_With
     (S : Settings_Type; Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun : Real) return Real_Result
   is
      C : constant Result := Star (Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun);
      R : Real_Result;
   begin
      if not Is_Ok (C) then
         return Bad (C);
      end if;
      R := Tidal (S, Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun);
      return (if Is_Ok (R.Outcome) then Done (R.Value) else R);
   end Tde_Tidal_Radius_With;

   function Tde_Tidal_Radius (Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun : Real) return Real_Result is
     (Tde_Tidal_Radius_With (Default_Settings, Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun));

   function Tde_Tidal_Radius_Rg_With
     (S : Settings_Type; Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun : Real) return Real_Result
   is
      C  : constant Result := Star (Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun);
      R  : Real_Result;
      Cc : constant Real := Get (S, "constants.speed_of_light");
   begin
      if not Is_Ok (C) then
         return Bad (C);
      end if;
      R := Tidal (S, Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun);
      if not Is_Ok (R.Outcome) then
         return R;
      end if;
      return Done (R.Value * Cc * Cc / (Get (S, "constants.solar_mass_parameter") * Mass_Msun));
   end Tde_Tidal_Radius_Rg_With;

   function Tde_Tidal_Radius_Rg (Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun : Real) return Real_Result is
     (Tde_Tidal_Radius_Rg_With (Default_Settings, Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun));

   function Tde_Penetration_Factor_With
     (S : Settings_Type; Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun, Pericentre_Radius : Real) return Real_Result
   is
      C : constant Result := Star (Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun);
      R : Real_Result;
   begin
      if not Is_Ok (C) then
         return Bad (C);
      elsif not Positive (Pericentre_Radius) then
         return Fail ("pericentre_radius");
      end if;
      R := Tidal (S, Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun);
      return (if Is_Ok (R.Outcome) then Done (R.Value / Pericentre_Radius) else R);
   end Tde_Penetration_Factor_With;

   function Tde_Penetration_Factor
     (Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun, Pericentre_Radius : Real) return Real_Result is
     (Tde_Penetration_Factor_With
        (Default_Settings, Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun, Pericentre_Radius));

   function Tde_Hills_Mass_Msun_With
     (S : Settings_Type; Star_Mass_Msun, Star_Radius_Rsun : Real) return Real_Result
   is
      Eta : Real_Result;
      X   : Real_Result;
      Cc  : constant Real := Get (S, "constants.speed_of_light");
      Gms : constant Real := Get (S, "constants.solar_mass_parameter");
   begin
      if not Positive (Star_Mass_Msun) then
         return Fail ("star_mass_msun");
      elsif not Positive (Star_Radius_Rsun) then
         return Fail ("star_radius_rsun");
      end if;
      Eta := Eta_Of (S);
      if not Is_Ok (Eta.Outcome) then
         return Eta;
      end if;
      X := X_Of (S);
      if not Is_Ok (X.Outcome) then
         return X;
      end if;
      return Done (Eta.Value * (Star_Radius_Rsun * Get (S, "constants.solar_radius") * Cc * Cc / X.Value) ** 1.5
                   / (Sqrt (Gms * Star_Mass_Msun) * Gms));
   end Tde_Hills_Mass_Msun_With;

   function Tde_Hills_Mass_Msun (Star_Mass_Msun, Star_Radius_Rsun : Real) return Real_Result is
     (Tde_Hills_Mass_Msun_With (Default_Settings, Star_Mass_Msun, Star_Radius_Rsun));

   function Tde_Debris_Energy_Spread_With
     (S : Settings_Type; Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun : Real) return Real_Result
   is
      C : constant Result := Star (Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun);
      R : Real_Result;
   begin
      if not Is_Ok (C) then
         return Bad (C);
      end if;
      R := Spread (S, Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun);
      return (if Is_Ok (R.Outcome) then Done (R.Value) else R);
   end Tde_Debris_Energy_Spread_With;

   function Tde_Debris_Energy_Spread (Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun : Real) return Real_Result is
     (Tde_Debris_Energy_Spread_With (Default_Settings, Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun));

   function Tde_Fallback_Time_Yr_With
     (S : Settings_Type; Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun : Real) return Real_Result
   is
      C : constant Result := Star (Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun);
      R : Real_Result;
   begin
      if not Is_Ok (C) then
         return Bad (C);
      end if;
      R := Tfb (S, Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun);
      return (if Is_Ok (R.Outcome) then Done (R.Value) else R);
   end Tde_Fallback_Time_Yr_With;

   function Tde_Fallback_Time_Yr (Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun : Real) return Real_Result is
     (Tde_Fallback_Time_Yr_With (Default_Settings, Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun));

   function Tde_Peak_Fallback_Rate_Msun_Yr_With
     (S : Settings_Type; Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun : Real) return Real_Result
   is
      C : constant Result := Star (Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun);
      R : Real_Result;
   begin
      if not Is_Ok (C) then
         return Bad (C);
      end if;
      R := Peak (S, Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun);
      return (if Is_Ok (R.Outcome) then Done (R.Value) else R);
   end Tde_Peak_Fallback_Rate_Msun_Yr_With;

   function Tde_Peak_Fallback_Rate_Msun_Yr (Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun : Real) return Real_Result is
     (Tde_Peak_Fallback_Rate_Msun_Yr_With (Default_Settings, Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun));

   function Tde_Fallback_Rate_Msun_Yr_With
     (S : Settings_Type; Time_Yr, Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun : Real) return Real_Result
   is
      C : constant Result := Star (Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun);
      N : Real_Result;
      T : Real_Result;
      P : Real_Result;
   begin
      if not Positive (Time_Yr) then
         return Fail ("time_yr");
      elsif not Is_Ok (C) then
         return Bad (C);
      end if;
      N := N_Of (S);
      if not Is_Ok (N.Outcome) then
         return N;
      end if;
      T := Tfb (S, Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun);
      if not Is_Ok (T.Outcome) then
         return T;
      end if;
      P := Peak (S, Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun);
      if not Is_Ok (P.Outcome) then
         return P;
      end if;
      if Time_Yr < T.Value then
         return Done (0.0);
      end if;
      return Done (P.Value * (Time_Yr / T.Value) ** (-N.Value));
   end Tde_Fallback_Rate_Msun_Yr_With;

   function Tde_Fallback_Rate_Msun_Yr
     (Time_Yr, Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun : Real) return Real_Result is
     (Tde_Fallback_Rate_Msun_Yr_With (Default_Settings, Time_Yr, Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun));

   function Tde_Peak_Fallback_Eddington_Ratio_With
     (S : Settings_Type; Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun : Real) return Real_Result
   is
      C : constant Result := Star (Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun);
      R : Real_Result;
   begin
      if not Is_Ok (C) then
         return Bad (C);
      end if;
      R := Ratio (S, Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun);
      return (if Is_Ok (R.Outcome) then Done (R.Value) else R);
   end Tde_Peak_Fallback_Eddington_Ratio_With;

   function Tde_Peak_Fallback_Eddington_Ratio (Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun : Real) return Real_Result is
     (Tde_Peak_Fallback_Eddington_Ratio_With (Default_Settings, Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun));

   function Tde_Super_Eddington_End_Time_Yr_With
     (S : Settings_Type; Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun : Real) return Real_Result
   is
      C : constant Result := Star (Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun);
      N : Real_Result;
      R : Real_Result;
      T : Real_Result;
   begin
      if not Is_Ok (C) then
         return Bad (C);
      end if;
      N := N_Of (S);
      if not Is_Ok (N.Outcome) then
         return N;
      end if;
      R := Ratio (S, Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun);
      if not Is_Ok (R.Outcome) then
         return R;
      elsif R.Value < 1.0 then
         return Fail ("mass_msun");
      end if;
      T := Tfb (S, Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun);
      if not Is_Ok (T.Outcome) then
         return T;
      end if;
      return Done (T.Value * R.Value ** (1.0 / N.Value));
   end Tde_Super_Eddington_End_Time_Yr_With;

   function Tde_Super_Eddington_End_Time_Yr (Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun : Real) return Real_Result is
     (Tde_Super_Eddington_End_Time_Yr_With (Default_Settings, Mass_Msun, Star_Mass_Msun, Star_Radius_Rsun));

end Ricemath_Blackhole.Tde;
