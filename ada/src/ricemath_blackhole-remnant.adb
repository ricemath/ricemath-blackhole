with Ada.Numerics;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Strings.Unbounded;
with Ricemath_Blackhole.Settings_Data;

package body Ricemath_Blackhole.Remnant is

   use Ada.Numerics.Long_Elementary_Functions;
   use Ada.Strings.Unbounded;

   Pi : constant Real := Ada.Numerics.Pi;

   function Fail (Argument : String) return Real_Result is
     ((Value => 0.0, Outcome => Failure (Out_Of_Range, Argument, "outside the range")));

   function Finite (V : Real) return Boolean is (V = V and then abs V <= Real'Last);

   function Done (V : Real) return Real_Result is
     (if Finite (V) then (Value => V, Outcome => Success)
      else (Value => 0.0, Outcome => Failure (Not_Finite, "result", "the result is not finite")));

   function Positive (V : Real) return Boolean is (Finite (V) and then V > 0.0);

   function Within (V, Lo, Hi : Real) return Boolean is (Finite (V) and then V >= Lo and then V <= Hi);

   function Get (S : Settings_Type; Key : String) return Real is
      M : Measured;
      O : Result;
   begin
      Settings_Get (S, Key, M, O);
      return M.Value;
   end Get;

   function Ratio_Ok (Q : Real) return Boolean is (Positive (Q) and then Q <= 1.0);

   --  Spin vectors of the two holes: spin 1 in the x-z plane, spin 2 turned by delta_phi.
   type Vec is array (1 .. 3) of Real;

   function Spin_Vectors_Ok (Spin1, Spin2, Tilt1, Tilt2, Dphi : Real) return String is
     (if not Within (Spin1, 0.0, 1.0) then "spin1"
      elsif not Within (Spin2, 0.0, 1.0) then "spin2"
      elsif not Within (Tilt1, 0.0, Pi) then "tilt1_rad"
      elsif not Within (Tilt2, 0.0, Pi) then "tilt2_rad"
      elsif not Finite (Dphi) then "delta_phi_rad"
      else "");

   --  The effective spin vector of the pair.
   function Chi_Tilde (Q, S1, S2, T1, T2, Dphi : Real) return Vec is
      Opq2 : constant Real := (Q + 1.0) * (Q + 1.0);
      Q2   : constant Real := Q * Q;
   begin
      return [(S1 * Sin (T1) + Q2 * (S2 * Sin (T2) * Cos (Dphi))) / Opq2,
              (Q2 * (S2 * Sin (T2) * Sin (Dphi))) / Opq2,
              (S1 * Cos (T1) + Q2 * (S2 * Cos (T2))) / Opq2];
   end Chi_Tilde;

   function Remnant_Final_Spin_Aligned_With
     (S : Settings_Type; Mass_Ratio, Spin1_Parallel, Spin2_Parallel : Real) return Real_Result
   is
      S4 : constant Real := Get (S, "remnant_spin.s4");
      S5 : constant Real := Get (S, "remnant_spin.s5");
      T0 : constant Real := Get (S, "remnant_spin.t0");
      T2 : constant Real := Get (S, "remnant_spin.t2");
      T3 : constant Real := Get (S, "remnant_spin.t3");
      Q2, Atil, Nu, Raw : Real;
   begin
      if not Ratio_Ok (Mass_Ratio) then
         return Fail ("mass_ratio");
      elsif not Within (Spin1_Parallel, -1.0, 1.0) then
         return Fail ("spin1_parallel");
      elsif not Within (Spin2_Parallel, -1.0, 1.0) then
         return Fail ("spin2_parallel");
      elsif not (Finite (S4) and then Finite (S5) and then Finite (T0) and then Finite (T2) and then Finite (T3)) then
         return Fail ("remnant_spin");
      end if;
      Q2 := Mass_Ratio * Mass_Ratio;
      Atil := (Spin1_Parallel + Q2 * Spin2_Parallel) / (Q2 + 1.0);
      Nu := Mass_Ratio / ((Mass_Ratio + 1.0) * (Mass_Ratio + 1.0));
      Raw := Atil + Atil * Nu * (S4 * Atil + S5 * Nu + T0) + Nu * (2.0 * Sqrt (3.0) + T2 * Nu + T3 * Nu * Nu);
      if abs Raw > 1.0 then
         return Done (if Raw < 0.0 then -1.0 else 1.0);
      end if;
      return Done (Raw);
   end Remnant_Final_Spin_Aligned_With;

   function Remnant_Final_Spin_Aligned (Mass_Ratio, Spin1_Parallel, Spin2_Parallel : Real) return Real_Result is
     (Remnant_Final_Spin_Aligned_With (Default_Settings, Mass_Ratio, Spin1_Parallel, Spin2_Parallel));

   function Remnant_Final_Spin_With
     (S : Settings_Type; Mass_Ratio, Spin1, Spin2, Tilt1_Rad, Tilt2_Rad, Delta_Phi_Rad : Real) return Real_Result
   is
      S4 : constant Real := Get (S, "remnant_spin.s4");
      S5 : constant Real := Get (S, "remnant_spin.s5");
      T0 : constant Real := Get (S, "remnant_spin.t0");
      T2 : constant Real := Get (S, "remnant_spin.t2");
      T3 : constant Real := Get (S, "remnant_spin.t3");
      Bad : constant String := Spin_Vectors_Ok (Spin1, Spin2, Tilt1_Rad, Tilt2_Rad, Delta_Phi_Rad);
      Opq2, W, Nu, Chi2, L, Raw : Real;
      Ct : Vec;
   begin
      if not Ratio_Ok (Mass_Ratio) then
         return Fail ("mass_ratio");
      elsif Bad /= "" then
         return Fail (Bad);
      elsif not (Finite (S4) and then Finite (S5) and then Finite (T0) and then Finite (T2) and then Finite (T3)) then
         return Fail ("remnant_spin");
      end if;
      Ct := Chi_Tilde (Mass_Ratio, Spin1, Spin2, Tilt1_Rad, Tilt2_Rad, Delta_Phi_Rad);
      Opq2 := (Mass_Ratio + 1.0) * (Mass_Ratio + 1.0);
      W := Mass_Ratio * Mass_Ratio + 1.0;
      Nu := Mass_Ratio / Opq2;
      Chi2 := Ct (1) * Ct (1) + Ct (2) * Ct (2) + Ct (3) * Ct (3);
      L := 2.0 * Sqrt (3.0) + T2 * Nu + T3 * Nu * Nu + S4 * (Opq2 * Opq2) / (W * W) * Chi2
           + (S5 * Nu + T0 + 2.0) * Opq2 / W * Ct (3);
      Raw := Sqrt (Ct (1) * Ct (1) + Ct (2) * Ct (2) + (Ct (3) + Nu * L) * (Ct (3) + Nu * L));
      return Done (Real'Min (Raw, 1.0));
   end Remnant_Final_Spin_With;

   function Remnant_Final_Spin
     (Mass_Ratio, Spin1, Spin2, Tilt1_Rad, Tilt2_Rad, Delta_Phi_Rad : Real) return Real_Result is
     (Remnant_Final_Spin_With (Default_Settings, Mass_Ratio, Spin1, Spin2, Tilt1_Rad, Tilt2_Rad, Delta_Phi_Rad));

   --  Radius of the innermost stable circular orbit of a Kerr hole of spin a (prograde: a > 0).
   function Isco_Spin_Of_Radius (R : Real) return Real is (Sqrt (R) / 3.0 * (4.0 - Sqrt (3.0 * R - 2.0)));

   function Isco_Spin_Slope (R : Real) return Real is
      Sq : constant Real := Sqrt (3.0 * R - 2.0);
   begin
      return ((4.0 - Sq) / (2.0 * Sqrt (R)) - 3.0 * Sqrt (R) / (2.0 * Sq)) / 3.0;
   end Isco_Spin_Slope;

   function Cbrt (X : Real) return Real is (if X < 0.0 then -((-X) ** (1.0 / 3.0)) else X ** (1.0 / 3.0));

   function Isco_Radius (A : Real) return Real is
   begin
      if abs A < 0.5 then
         declare
            R, Step : Real := 6.0;
         begin
            for K in 1 .. 60 loop
               Step := (Isco_Spin_Of_Radius (R) - A) / Isco_Spin_Slope (R);
               R := R - Step;
               exit when abs Step <= 4.0 * Real'Model_Epsilon * abs R;
            end loop;
            return R;
         end;
      else
         declare
            Z1   : constant Real := 1.0 + Cbrt (1.0 - A * A) * (Cbrt (1.0 + A) + Cbrt (1.0 - A));
            Z2   : constant Real := Sqrt (3.0 * A * A + Z1 * Z1);
            Sign : constant Real := (if A < 0.0 then -1.0 else 1.0);
         begin
            return 3.0 + Z2 - Sign * Sqrt ((3.0 - Z1) * (3.0 + Z1 + 2.0 * Z2));
         end;
      end if;
   end Isco_Radius;

   function Remnant_Final_Mass_Fraction_With
     (S : Settings_Type; Mass_Ratio, Spin1_Parallel, Spin2_Parallel : Real) return Real_Result
   is
      P0 : constant Real := Get (S, "radiated_energy.p0");
      P1 : constant Real := Get (S, "radiated_energy.p1");
      Opq2, Atil, Nu, E, Erad : Real;
   begin
      if not Ratio_Ok (Mass_Ratio) then
         return Fail ("mass_ratio");
      elsif not Within (Spin1_Parallel, -1.0, 1.0) then
         return Fail ("spin1_parallel");
      elsif not Within (Spin2_Parallel, -1.0, 1.0) then
         return Fail ("spin2_parallel");
      elsif not (Finite (P0) and then Finite (P1)) then
         return Fail ("radiated_energy");
      end if;
      Opq2 := (Mass_Ratio + 1.0) * (Mass_Ratio + 1.0);
      Atil := (Spin1_Parallel + Mass_Ratio * Mass_Ratio * Spin2_Parallel) / Opq2;
      Nu := Mass_Ratio / Opq2;
      E := Sqrt (1.0 - 2.0 / (3.0 * Isco_Radius (Atil)));
      Erad := Nu * (1.0 - E) + Nu * Nu * 4.0 * (P0 * 4.0 + P1 * Atil * (Atil + 1.0) * 16.0 + E - 1.0);
      return Done (1.0 - Erad);
   end Remnant_Final_Mass_Fraction_With;

   function Remnant_Final_Mass_Fraction (Mass_Ratio, Spin1_Parallel, Spin2_Parallel : Real) return Real_Result is
     (Remnant_Final_Mass_Fraction_With (Default_Settings, Mass_Ratio, Spin1_Parallel, Spin2_Parallel));

   function Remnant_Recoil_Speed_Km_S_With
     (S : Settings_Type; Mass_Ratio, Spin1, Spin2, Tilt1_Rad, Tilt2_Rad, Delta_Phi_Rad, Phase_Rad : Real)
      return Real_Result
   is
      A    : constant Real := Get (S, "recoil.a_km_s");
      B    : constant Real := Get (S, "recoil.b");
      H    : constant Real := Get (S, "recoil.h_km_s");
      V11  : constant Real := Get (S, "recoil.v11_km_s");
      Va   : constant Real := Get (S, "recoil.va_km_s");
      Vb   : constant Real := Get (S, "recoil.vb_km_s");
      Vc   : constant Real := Get (S, "recoil.vc_km_s");
      C2   : constant Real := Get (S, "recoil.c2_km_s");
      C3   : constant Real := Get (S, "recoil.c3_km_s");
      Zeta : constant Real := Get (S, "recoil.zeta_deg");
      Bad  : constant String := Spin_Vectors_Ok (Spin1, Spin2, Tilt1_Rad, Tilt2_Rad, Delta_Phi_Rad);
      Q, Opq, Opq2, Nu, Nu2, Xp, Dpar, Dperp, Cperp, Vm, Vperp, Vpar, Zr : Real;
      C1v, C2v, Dlt : Vec;
   begin
      if not Ratio_Ok (Mass_Ratio) then
         return Fail ("mass_ratio");
      elsif Bad /= "" then
         return Fail (Bad);
      elsif not Finite (Phase_Rad) then
         return Fail ("phase_rad");
      elsif not (Finite (A) and then Finite (B) and then Finite (H) and then Finite (V11) and then Finite (Va) and then Finite (Vb)
                 and then Finite (Vc) and then Finite (C2) and then Finite (C3) and then Finite (Zeta))
      then
         return Fail ("recoil");
      end if;
      Q := Mass_Ratio;
      Opq := Q + 1.0;
      Opq2 := Opq * Opq;
      Nu := Q / Opq2;
      C1v := [Spin1 * Sin (Tilt1_Rad), 0.0, Spin1 * Cos (Tilt1_Rad)];
      C2v := [Spin2 * Sin (Tilt2_Rad) * Cos (Delta_Phi_Rad), Spin2 * Sin (Tilt2_Rad) * Sin (Delta_Phi_Rad),
              Spin2 * Cos (Tilt2_Rad)];
      declare
         Chit : constant Vec :=
           [(C1v (1) + Q * Q * C2v (1)) / Opq2, (C1v (2) + Q * Q * C2v (2)) / Opq2,
            (C1v (3) + Q * Q * C2v (3)) / Opq2];
      begin
         Dlt := [(C1v (1) - Q * C2v (1)) / Opq, (C1v (2) - Q * C2v (2)) / Opq, (C1v (3) - Q * C2v (3)) / Opq];
         Xp := Chit (3);
         Cperp := Sqrt (Chit (1) * Chit (1) + Chit (2) * Chit (2));
      end;
      Dpar := Dlt (3);
      Dperp := Sqrt (Dlt (1) * Dlt (1) + Dlt (2) * Dlt (2));
      Nu2 := Nu * Nu;
      Vm := A * Nu2 * ((1.0 - Q) / Opq) * (B * Nu + 1.0);
      Vperp := H * Nu2 * Dpar;
      Vpar := Nu2 * 16.0
              * (Dperp * (V11 + Va * Xp * 2.0 + Vb * Xp * Xp * 4.0 + Vc * Xp * Xp * Xp * 8.0)
                 + Cperp * Dpar * 2.0 * (C2 + C3 * Xp * 2.0))
              * Cos (Phase_Rad);
      Zr := Zeta * Pi / 180.0;
      declare
         X : constant Real := Vm + Vperp * Cos (Zr);
         Y : constant Real := Vperp * Sin (Zr);
      begin
         return Done (Sqrt (X * X + Y * Y + Vpar * Vpar));
      end;
   end Remnant_Recoil_Speed_Km_S_With;

   function Remnant_Recoil_Speed_Km_S
     (Mass_Ratio, Spin1, Spin2, Tilt1_Rad, Tilt2_Rad, Delta_Phi_Rad, Phase_Rad : Real) return Real_Result is
     (Remnant_Recoil_Speed_Km_S_With
        (Default_Settings, Mass_Ratio, Spin1, Spin2, Tilt1_Rad, Tilt2_Rad, Delta_Phi_Rad, Phase_Rad));

   --  The coefficient of a quasinormal mode (a calibration set of the field quasinormal_mode).
   --  Index is the position of the mode in Set_Keys, or -1 when the key is not a mode.
   function Mode_Index (Key : String) return Integer is
      use Ricemath_Blackhole.Settings_Data;
      Field : Integer := -1;
   begin
      for F in Field_Keys'Range loop
         if To_String (Field_Keys (F)) = "quasinormal_mode" then
            Field := F;
         end if;
      end loop;
      for I in Set_Keys'Range loop
         if To_String (Set_Keys (I)) = Key and then Set_Fields (I) = Field then
            return I;
         end if;
      end loop;
      return -1;
   end Mode_Index;

   function Coefficient (Index : Natural; Name : String) return Real is
      use Ricemath_Blackhole.Settings_Data;
   begin
      for V of Named_Values loop
         if V.Set = Index and then To_String (V.Coefficient) = Name then
            return V.Value;
         end if;
      end loop;
      return 0.0;
   end Coefficient;

   function No_Mode return Real_Result is
     ((Value => 0.0,
       Outcome => Failure (Unknown_Set, "mode_key", "no calibration set has this key")));

   function Remnant_Qnm_Frequency_Hz_With
     (S : Settings_Type; Mode_Key : String; Mass_Final_Msun, Spin_Final : Real) return Real_Result
   is
      I : constant Integer := Mode_Index (Mode_Key);
      F1, F2, F3 : Real;
   begin
      if I < 0 then
         return No_Mode;
      elsif not Positive (Mass_Final_Msun) then
         return Fail ("mass_final_msun");
      elsif not (Finite (Spin_Final) and then Spin_Final >= 0.0 and then Spin_Final < 1.0) then
         return Fail ("spin_final");
      end if;
      F1 := Coefficient (I, "f1");
      F2 := Coefficient (I, "f2");
      F3 := Coefficient (I, "f3");
      declare
         C  : constant Real := Get (S, "constants.speed_of_light");
         Gm : constant Real := Get (S, "constants.solar_mass_parameter");
         F  : constant Real := F1 + F2 * (1.0 - Spin_Final) ** F3;
      begin
         return Done (F * C * C * C / (Gm * Mass_Final_Msun * (2.0 * Pi)));
      end;
   end Remnant_Qnm_Frequency_Hz_With;

   function Remnant_Qnm_Frequency_Hz (Mode_Key : String; Mass_Final_Msun, Spin_Final : Real) return Real_Result is
     (Remnant_Qnm_Frequency_Hz_With (Default_Settings, Mode_Key, Mass_Final_Msun, Spin_Final));

   function Remnant_Qnm_Quality_Factor (Mode_Key : String; Spin_Final : Real) return Real_Result is
      I : constant Integer := Mode_Index (Mode_Key);
   begin
      if I < 0 then
         return No_Mode;
      elsif not (Finite (Spin_Final) and then Spin_Final >= 0.0 and then Spin_Final < 1.0) then
         return Fail ("spin_final");
      end if;
      return Done (Coefficient (I, "q1") + Coefficient (I, "q2") * (1.0 - Spin_Final) ** Coefficient (I, "q3"));
   end Remnant_Qnm_Quality_Factor;

end Ricemath_Blackhole.Remnant;
