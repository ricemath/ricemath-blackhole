with Ada.Numerics;
with Ada.Numerics.Long_Elementary_Functions;

package body Ricemath_Blackhole.Kerr is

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

   function Spin_Ok (Spin : Real) return Boolean is (Finite (Spin) and then Spin >= -1.0 and then Spin <= 1.0);

   function Mass_Ok (Mass : Real) return Boolean is (Finite (Mass) and then Mass > 0.0);

   function Cbrt (X : Real) return Real is (if X <= 0.0 then 0.0 else X ** (1.0 / 3.0));

   function Photon_Raw (A : Real) return Real is
     (if A = 1.0 then 1.0 else 2.0 * (1.0 + Cos ((2.0 / 3.0) * Arccos (-A))));

   function Isco_Raw (A : Real) return Real is
      Z1 : constant Real := 1.0 + Cbrt ((1.0 - A) * (1.0 + A)) * (Cbrt (1.0 + A) + Cbrt (1.0 - A));
      Z2 : constant Real := Sqrt (3.0 * A * A + Z1 * Z1);
      Sg : constant Real := (if A >= 0.0 then 1.0 else -1.0);
      R  : Real := 3.0 + Z2 - Sg * Sqrt (Real'Max (0.0, (3.0 - Z1) * (3.0 + Z1 + 2.0 * Z2)));
      X, F, Df : Real;
   begin
      if abs A <= 99.0 / 100.0 then
         --  One Newton step restores the digits that `3 - Z1` loses near spin 0.
         X := Sqrt (R);
         F := R * R - 6.0 * R + 8.0 * A * X - 3.0 * A * A;
         Df := 2.0 * R - 6.0 + 4.0 * A / X;
         if Df /= 0.0 then
            R := R - F / Df;
         end if;
      end if;
      return R;
   end Isco_Raw;

   function Energy_Raw (A, R : Real) return Real is
      X : constant Real := Sqrt (R);
      N : constant Real := R * X - 2.0 * X + A;
      D : constant Real := R * X - 3.0 * X + 2.0 * A;
   begin
      return N / (R * Sqrt (Sqrt (R)) / X * Sqrt (D));
   end Energy_Raw;

   function Orbital_Raw (S : Settings_Type; M, A, R : Real) return Real is
      C  : constant Real := Get (S, "constants.speed_of_light");
      Gm : constant Real := Get (S, "constants.solar_mass_parameter") * M;
   begin
      return C * C * C / (2.0 * Pi * Gm) / (R * Sqrt (R) + A);
   end Orbital_Raw;

   --  The radius must lie above the photon orbit of the spin.
   function Above_Photon (Spin, Radius_Rg : Real) return Boolean is
     (Finite (Radius_Rg) and then Radius_Rg > Photon_Raw (Spin));

   function Kerr_Gravitational_Radius_With (S : Settings_Type; Mass_Msun : Real) return Real_Result is
      C : Real;
   begin
      if not Mass_Ok (Mass_Msun) then
         return Fail ("mass_msun");
      end if;
      C := Get (S, "constants.speed_of_light");
      return Done (Get (S, "constants.solar_mass_parameter") * Mass_Msun / (C * C));
   end Kerr_Gravitational_Radius_With;

   function Kerr_Gravitational_Radius (Mass_Msun : Real) return Real_Result is
     (Kerr_Gravitational_Radius_With (Default_Settings, Mass_Msun));

   function Kerr_Horizon_Radius_Rg (Spin : Real) return Real_Result is
     (if not Spin_Ok (Spin) then Fail ("spin") else Done (1.0 + Sqrt ((1.0 - Spin) * (1.0 + Spin))));

   function Kerr_Isco_Radius_Rg (Spin : Real) return Real_Result is
     (if not Spin_Ok (Spin) then Fail ("spin") else Done (Isco_Raw (Spin)));

   function Kerr_Photon_Orbit_Radius_Rg (Spin : Real) return Real_Result is
     (if not Spin_Ok (Spin) then Fail ("spin") else Done (Photon_Raw (Spin)));

   function Kerr_Orbit_Specific_Energy (Spin, Radius_Rg : Real) return Real_Result is
     (if not Spin_Ok (Spin) then Fail ("spin")
      elsif not Above_Photon (Spin, Radius_Rg) then Fail ("radius_rg")
      else Done (Energy_Raw (Spin, Radius_Rg)));

   function Kerr_Isco_Efficiency (Spin : Real) return Real_Result is
     (if not Spin_Ok (Spin) then Fail ("spin")
      else Done ((2.0 / 3.0 / Isco_Raw (Spin)) / (1.0 + Sqrt (1.0 - 2.0 / 3.0 / Isco_Raw (Spin)))));

   function Kerr_Spin_From_Isco_Efficiency (Efficiency : Real) return Real_Result is
      Slack : constant Real := 8.0 * Real'Model_Epsilon;
      Lo    : constant Real := 1.0 - Sqrt (25.0 / 27.0) - Slack;
      Hi    : constant Real := 1.0 - Sqrt (1.0 / 3.0) + Slack;
      R, S  : Real;
   begin
      if not (Finite (Efficiency) and then Efficiency >= Lo and then Efficiency <= Hi) then
         return Fail ("efficiency");
      end if;
      R := 2.0 / (3.0 * Efficiency * (2.0 - Efficiency));
      S := Sqrt (Real'Max (0.0, 3.0 * R - 2.0));
      return Done (Real'Min (1.0, Real'Max (-1.0, Sqrt (R) * (4.0 - S) / 3.0)));
   end Kerr_Spin_From_Isco_Efficiency;

   function Kerr_Orbital_Frequency_Hz_With
     (S : Settings_Type; Mass_Msun, Spin, Radius_Rg : Real) return Real_Result is
     (if not Mass_Ok (Mass_Msun) then Fail ("mass_msun")
      elsif not Spin_Ok (Spin) then Fail ("spin")
      elsif not Above_Photon (Spin, Radius_Rg) then Fail ("radius_rg")
      else Done (Orbital_Raw (S, Mass_Msun, Spin, Radius_Rg)));

   function Kerr_Orbital_Frequency_Hz (Mass_Msun, Spin, Radius_Rg : Real) return Real_Result is
     (Kerr_Orbital_Frequency_Hz_With (Default_Settings, Mass_Msun, Spin, Radius_Rg));

   function Kerr_Radial_Epicyclic_Frequency_Hz_With
     (S : Settings_Type; Mass_Msun, Spin, Radius_Rg : Real) return Real_Result
   is
      Isco : Real;
      Q    : Real;
   begin
      if not Mass_Ok (Mass_Msun) then
         return Fail ("mass_msun");
      elsif not Spin_Ok (Spin) then
         return Fail ("spin");
      end if;
      Isco := Isco_Raw (Spin);
      if not (Finite (Radius_Rg) and then Radius_Rg >= Isco) then
         return Fail ("radius_rg");
      elsif Radius_Rg = Isco then
         return Done (0.0);
      end if;
      Q := Real'Max (0.0, 1.0 - 6.0 / Radius_Rg + 8.0 * Spin / (Radius_Rg * Sqrt (Radius_Rg))
                          - 3.0 * Spin * Spin / (Radius_Rg * Radius_Rg));
      return Done (Orbital_Raw (S, Mass_Msun, Spin, Radius_Rg) * Sqrt (Q));
   end Kerr_Radial_Epicyclic_Frequency_Hz_With;

   function Kerr_Radial_Epicyclic_Frequency_Hz (Mass_Msun, Spin, Radius_Rg : Real) return Real_Result is
     (Kerr_Radial_Epicyclic_Frequency_Hz_With (Default_Settings, Mass_Msun, Spin, Radius_Rg));

   function Kerr_Vertical_Epicyclic_Frequency_Hz_With
     (S : Settings_Type; Mass_Msun, Spin, Radius_Rg : Real) return Real_Result
   is
      Q : Real;
   begin
      if not Mass_Ok (Mass_Msun) then
         return Fail ("mass_msun");
      elsif not Spin_Ok (Spin) then
         return Fail ("spin");
      elsif not Above_Photon (Spin, Radius_Rg) then
         return Fail ("radius_rg");
      end if;
      Q := Real'Max (0.0, 1.0 - 4.0 * Spin / (Radius_Rg * Sqrt (Radius_Rg))
                          + 3.0 * Spin * Spin / (Radius_Rg * Radius_Rg));
      return Done (Orbital_Raw (S, Mass_Msun, Spin, Radius_Rg) * Sqrt (Q));
   end Kerr_Vertical_Epicyclic_Frequency_Hz_With;

   function Kerr_Vertical_Epicyclic_Frequency_Hz (Mass_Msun, Spin, Radius_Rg : Real) return Real_Result is
     (Kerr_Vertical_Epicyclic_Frequency_Hz_With (Default_Settings, Mass_Msun, Spin, Radius_Rg));

end Ricemath_Blackhole.Kerr;
