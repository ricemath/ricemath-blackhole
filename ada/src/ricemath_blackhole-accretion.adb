with Ada.Numerics;
with Ada.Numerics.Long_Elementary_Functions;

package body Ricemath_Blackhole.Accretion is

   use Ada.Numerics.Long_Elementary_Functions;

   Pi       : constant Real := Ada.Numerics.Pi;
   Erg_Per_W : constant Real := 1.0e7;
   Top_Index : constant Real := 5.0 / 3.0;
   Series_Below : constant Real := 1.0 / 100.0;
   Series_Terms : constant := 12;

   --  Failure as a Real_Result.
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
   function Not_Negative (V : Real) return Boolean is (Finite (V) and then V >= 0.0);
   function Unit_Interval (V : Real) return Boolean is (Finite (V) and then V > 0.0 and then V <= 1.0);

   --  The mass of the sun in kg: GM / G.
   function Solar_Mass (S : Settings_Type) return Real is
     (Get (S, "constants.solar_mass_parameter") / Get (S, "constants.gravitational_constant"));

   function Log1p (X : Real) return Real is
      U : constant Real := 1.0 + X;
   begin
      if U = 1.0 then
         return X;
      end if;
      return Log (U) * X / (U - 1.0);
   end Log1p;

   function Mu_E_Bad (S : Settings_Type) return Boolean is
      V : constant Real := Get (S, "electron_mean_molecular_weight");
   begin
      return not (Finite (V) and then V >= 1.0 and then V <= 2.5);
   end Mu_E_Bad;

   function Eddington_Luminosity_With (S : Settings_Type; M : Real) return Real is
   begin
      return 4.0 * Pi * Get (S, "constants.solar_mass_parameter") * M * Get (S, "constants.proton_mass")
        * Get (S, "constants.speed_of_light") * Get (S, "electron_mean_molecular_weight")
        / Get (S, "constants.thomson_cross_section");
   end Eddington_Luminosity_With;

   function Accretion_Eddington_Luminosity_Erg_S_With (S : Settings_Type; Mass_Msun : Real) return Real_Result is
   begin
      if not Positive (Mass_Msun) then
         return Fail ("mass_msun");
      elsif Mu_E_Bad (S) then
         return Fail ("electron_mean_molecular_weight");
      end if;
      return Done (Eddington_Luminosity_With (S, Mass_Msun) * Erg_Per_W);
   end Accretion_Eddington_Luminosity_Erg_S_With;

   function Accretion_Eddington_Luminosity_Erg_S (Mass_Msun : Real) return Real_Result is
     (Accretion_Eddington_Luminosity_Erg_S_With (Default_Settings, Mass_Msun));

   function Accretion_Eddington_Accretion_Rate_Msun_Yr_With (S : Settings_Type; Mass_Msun : Real) return Real_Result is
      Eta : constant Real := Get (S, "eddington_rate_efficiency");
      C   : constant Real := Get (S, "constants.speed_of_light");
   begin
      if not Positive (Mass_Msun) then
         return Fail ("mass_msun");
      elsif Mu_E_Bad (S) then
         return Fail ("electron_mean_molecular_weight");
      elsif not Unit_Interval (Eta) then
         return Fail ("eddington_rate_efficiency");
      end if;
      declare
         Kg_S : constant Real := Eddington_Luminosity_With (S, Mass_Msun) / (Eta * C * C);
      begin
         return Done (Kg_S * Get (S, "constants.julian_year") / Solar_Mass (S));
      end;
   end Accretion_Eddington_Accretion_Rate_Msun_Yr_With;

   function Accretion_Eddington_Accretion_Rate_Msun_Yr (Mass_Msun : Real) return Real_Result is
     (Accretion_Eddington_Accretion_Rate_Msun_Yr_With (Default_Settings, Mass_Msun));

   --  The flux of the thin disc, or the failing result.
   procedure Flux_Of
     (S : Settings_Type; M, Mdot, R, Rin : Real; Flux : out Real; Outcome : out Real_Result)
   is
   begin
      Flux := 0.0;
      Outcome := (Value => 0.0, Outcome => Success);
      if not Positive (M) then
         Outcome := Fail ("mass_msun");
      elsif not Not_Negative (Mdot) then
         Outcome := Fail ("accretion_rate_msun_yr");
      elsif not (Finite (Rin) and then Rin >= 1.0) then
         Outcome := Fail ("inner_radius_rg");
      elsif not (Finite (R) and then R >= Rin) then
         Outcome := Fail ("radius_rg");
      else
         declare
            GM : constant Real := Get (S, "constants.solar_mass_parameter") * M;
            C  : constant Real := Get (S, "constants.speed_of_light");
            Radius : constant Real := R * GM / (C * C);
            Per_Rate : constant Real :=
              3.0 * GM * (Solar_Mass (S) / Get (S, "constants.julian_year")) / (8.0 * Pi * Radius * Radius * Radius);
            Sq : constant Real := Sqrt (Rin / R);
            One_Minus_S : constant Real := (R - Rin) / (R * (1.0 + Sq));
         begin
            Flux := Per_Rate * Mdot * One_Minus_S;
         end;
      end if;
   end Flux_Of;

   function Accretion_Thin_Disc_Flux_With
     (S : Settings_Type; Mass_Msun, Accretion_Rate_Msun_Yr, Radius_Rg, Inner_Radius_Rg : Real) return Real_Result
   is
      F : Real;
      O : Real_Result;
   begin
      Flux_Of (S, Mass_Msun, Accretion_Rate_Msun_Yr, Radius_Rg, Inner_Radius_Rg, F, O);
      if O.Outcome.Status /= Ok then
         return O;
      end if;
      return Done (F);
   end Accretion_Thin_Disc_Flux_With;

   function Accretion_Thin_Disc_Flux
     (Mass_Msun, Accretion_Rate_Msun_Yr, Radius_Rg, Inner_Radius_Rg : Real) return Real_Result is
     (Accretion_Thin_Disc_Flux_With
        (Default_Settings, Mass_Msun, Accretion_Rate_Msun_Yr, Radius_Rg, Inner_Radius_Rg));

   function Accretion_Thin_Disc_Temperature_With
     (S : Settings_Type; Mass_Msun, Accretion_Rate_Msun_Yr, Radius_Rg, Inner_Radius_Rg : Real) return Real_Result
   is
      F : Real;
      O : Real_Result;
   begin
      Flux_Of (S, Mass_Msun, Accretion_Rate_Msun_Yr, Radius_Rg, Inner_Radius_Rg, F, O);
      if O.Outcome.Status /= Ok then
         return O;
      end if;
      return Done (Sqrt (Sqrt (F / Get (S, "constants.stefan_boltzmann_constant"))));
   end Accretion_Thin_Disc_Temperature_With;

   function Accretion_Thin_Disc_Temperature
     (Mass_Msun, Accretion_Rate_Msun_Yr, Radius_Rg, Inner_Radius_Rg : Real) return Real_Result is
     (Accretion_Thin_Disc_Temperature_With
        (Default_Settings, Mass_Msun, Accretion_Rate_Msun_Yr, Radius_Rg, Inner_Radius_Rg));

   function Accretion_Disc_Viscous_Time_Yr_With
     (S : Settings_Type; Mass_Msun, Radius_Rg, Viscosity_Alpha, Aspect_Ratio : Real) return Real_Result is
   begin
      if not Positive (Mass_Msun) then
         return Fail ("mass_msun");
      elsif not Positive (Radius_Rg) then
         return Fail ("radius_rg");
      elsif not Unit_Interval (Viscosity_Alpha) then
         return Fail ("viscosity_alpha");
      elsif not Unit_Interval (Aspect_Ratio) then
         return Fail ("aspect_ratio");
      end if;
      declare
         C : constant Real := Get (S, "constants.speed_of_light");
      begin
         return Done
           (Radius_Rg * Sqrt (Radius_Rg) * Get (S, "constants.solar_mass_parameter") * Mass_Msun
            / (Viscosity_Alpha * Aspect_Ratio * Aspect_Ratio * C * C * C) / Get (S, "constants.julian_year"));
      end;
   end Accretion_Disc_Viscous_Time_Yr_With;

   function Accretion_Disc_Viscous_Time_Yr
     (Mass_Msun, Radius_Rg, Viscosity_Alpha, Aspect_Ratio : Real) return Real_Result is
     (Accretion_Disc_Viscous_Time_Yr_With (Default_Settings, Mass_Msun, Radius_Rg, Viscosity_Alpha, Aspect_Ratio));

   function Accretion_Toomre_Q_Gas_With
     (S : Settings_Type; Sound_Speed, Epicyclic_Frequency, Surface_Density : Real) return Real_Result is
   begin
      if not Positive (Sound_Speed) then
         return Fail ("sound_speed");
      elsif not Positive (Epicyclic_Frequency) then
         return Fail ("epicyclic_frequency");
      elsif not Positive (Surface_Density) then
         return Fail ("surface_density");
      end if;
      return Done
        (Sound_Speed * Epicyclic_Frequency / (Pi * Get (S, "constants.gravitational_constant") * Surface_Density));
   end Accretion_Toomre_Q_Gas_With;

   function Accretion_Toomre_Q_Gas (Sound_Speed, Epicyclic_Frequency, Surface_Density : Real) return Real_Result is
     (Accretion_Toomre_Q_Gas_With (Default_Settings, Sound_Speed, Epicyclic_Frequency, Surface_Density));

   function Accretion_Bondi_Radius_With (S : Settings_Type; Mass_Msun, Sound_Speed : Real) return Real_Result is
      F : constant Real := Get (S, "bondi_radius_factor");
   begin
      if not Positive (Mass_Msun) then
         return Fail ("mass_msun");
      elsif not Positive (Sound_Speed) then
         return Fail ("sound_speed");
      elsif not (Finite (F) and then F >= 1.0 and then F <= 2.0) then
         return Fail ("bondi_radius_factor");
      end if;
      return Done (F * Get (S, "constants.solar_mass_parameter") * Mass_Msun / (Sound_Speed * Sound_Speed));
   end Accretion_Bondi_Radius_With;

   function Accretion_Bondi_Radius (Mass_Msun, Sound_Speed : Real) return Real_Result is
     (Accretion_Bondi_Radius_With (Default_Settings, Mass_Msun, Sound_Speed));

   --  lambda of the index: 1/4 at 5/3, a series near 1.
   function Eigen (Gamma : Real) return Real is
      D : constant Real := Gamma - 1.0;
      Ln2 : constant Real := Log (2.0);
   begin
      if Gamma >= Top_Index then
         return 0.25;
      end if;
      if D < Series_Below then
         declare
            X : constant Real := 1.5 * D;
            Sum, P : Real := 0.0;
         begin
            P := 1.0;
            for J in 1 .. Series_Terms loop
               P := P * X;
               Sum := Sum + P / (Real (J) * (Real (J) + 1.0));
            end loop;
            return Exp (1.5 - 2.0 * Ln2 - 1.5 * Sum);
         end;
      end if;
      declare
         L : constant Real := Log1p (-1.5 * D);
      begin
         return Exp (-2.0 * Ln2 - (2.0 - 3.0 * D) * L / (2.0 * D));
      end;
   end Eigen;

   function Index_Bad (Gamma : Real) return Boolean is
     (not (Finite (Gamma) and then Gamma >= 1.0 and then Gamma <= Top_Index));

   function Accretion_Bondi_Eigenvalue (Adiabatic_Index : Real) return Real_Result is
   begin
      if Index_Bad (Adiabatic_Index) then
         return Fail ("adiabatic_index");
      end if;
      return Done (Eigen (Adiabatic_Index));
   end Accretion_Bondi_Eigenvalue;

   function Accretion_Bondi_Accretion_Rate_Msun_Yr_With
     (S : Settings_Type; Mass_Msun, Density, Sound_Speed, Adiabatic_Index : Real) return Real_Result is
   begin
      if not Positive (Mass_Msun) then
         return Fail ("mass_msun");
      elsif not Positive (Density) then
         return Fail ("density");
      elsif not Positive (Sound_Speed) then
         return Fail ("sound_speed");
      elsif Index_Bad (Adiabatic_Index) then
         return Fail ("adiabatic_index");
      end if;
      declare
         GM : constant Real := Get (S, "constants.solar_mass_parameter") * Mass_Msun;
         Kg_S : constant Real :=
           4.0 * Pi * Eigen (Adiabatic_Index) * GM * GM * Density / (Sound_Speed * Sound_Speed * Sound_Speed);
      begin
         return Done (Kg_S * Get (S, "constants.julian_year") / Solar_Mass (S));
      end;
   end Accretion_Bondi_Accretion_Rate_Msun_Yr_With;

   function Accretion_Bondi_Accretion_Rate_Msun_Yr
     (Mass_Msun, Density, Sound_Speed, Adiabatic_Index : Real) return Real_Result is
     (Accretion_Bondi_Accretion_Rate_Msun_Yr_With
        (Default_Settings, Mass_Msun, Density, Sound_Speed, Adiabatic_Index));

   function Accretion_Bondi_Hoyle_Lyttleton_Rate_Msun_Yr_With
     (S : Settings_Type; Mass_Msun, Density, Sound_Speed, Relative_Speed : Real) return Real_Result
   is
      F : constant Real := Get (S, "bondi_hoyle_factor");
   begin
      if not Positive (Mass_Msun) then
         return Fail ("mass_msun");
      elsif not Positive (Density) then
         return Fail ("density");
      elsif not Positive (Sound_Speed) then
         return Fail ("sound_speed");
      elsif not Not_Negative (Relative_Speed) then
         return Fail ("relative_speed");
      elsif not (Finite (F) and then F > 0.0 and then F <= 4.0) then
         return Fail ("bondi_hoyle_factor");
      end if;
      declare
         GM : constant Real := Get (S, "constants.solar_mass_parameter") * Mass_Msun;
         W  : constant Real := Sound_Speed * Sound_Speed + Relative_Speed * Relative_Speed;
         Kg_S : constant Real := F * Pi * GM * GM * Density / (W * Sqrt (W));
      begin
         return Done (Kg_S * Get (S, "constants.julian_year") / Solar_Mass (S));
      end;
   end Accretion_Bondi_Hoyle_Lyttleton_Rate_Msun_Yr_With;

   function Accretion_Bondi_Hoyle_Lyttleton_Rate_Msun_Yr
     (Mass_Msun, Density, Sound_Speed, Relative_Speed : Real) return Real_Result is
     (Accretion_Bondi_Hoyle_Lyttleton_Rate_Msun_Yr_With
        (Default_Settings, Mass_Msun, Density, Sound_Speed, Relative_Speed));

end Ricemath_Blackhole.Accretion;
